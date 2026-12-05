#!/usr/bin/env bash
# Regenerates demo.gif at the repository root using VHS and mocked audio devices.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_DIR="$(mktemp -d)"
trap 'rm -rf "$DEMO_DIR"' EXIT

mkdir -p "$DEMO_DIR/bin"
touch "$DEMO_DIR/movie.mkv"

cat <<'EOF' > "$DEMO_DIR/bin/ffprobe"
#!/usr/bin/env bash
cat <<'JSON'
{
  "streams": [
    {"index": 1, "codec_name": "ac3", "sample_rate": "48000", "channels": 6, "channel_layout": "5.1(side)", "tags": {"language": "por", "title": "Dubbed 5.1"}},
    {"index": 2, "codec_name": "aac", "sample_rate": "48000", "channels": 2, "channel_layout": "stereo", "tags": {"language": "eng", "title": "Original 2.0"}}
  ]
}
JSON
EOF

cat <<'EOF' > "$DEMO_DIR/bin/vlc"
#!/usr/bin/env bash
echo "$$" > "$DEMO_DIR/vlc.pid"
echo "70" > "$DEMO_DIR/vol1"
echo "100" > "$DEMO_DIR/vol2"
echo "0" > "$DEMO_DIR/mute1"
echo "0" > "$DEMO_DIR/mute2"
trap 'exit 0' TERM INT
while true; do sleep 0.2; done
EOF

cat <<'EOF' > "$DEMO_DIR/bin/pactl"
#!/usr/bin/env python3
import json, os, pathlib, sys

state = pathlib.Path(os.environ["DEMO_DIR"])
args = sys.argv[1:]

if args[:2] == ["--format=json", "list"] and len(args) > 2:
    if args[2] == "sinks":
        print(json.dumps([
            {"name": "bluez_speaker", "description": "Bluetooth Speaker", "state": "RUNNING"},
            {"name": "wired_headphones", "description": "Wired Headphones", "state": "RUNNING"},
            {"name": "hdmi_monitor", "description": "HDMI Monitor Audio", "state": "SUSPENDED"},
        ]))
        sys.exit(0)
    if args[2] == "sink-inputs":
        pid_file = state / "vlc.pid"
        if not pid_file.exists():
            print("[]")
            sys.exit(0)
        pid = pid_file.read_text().strip()
        v1 = (state / "vol1").read_text().strip()
        v2 = (state / "vol2").read_text().strip()
        m1 = (state / "mute1").read_text().strip() == "1"
        m2 = (state / "mute2").read_text().strip() == "1"
        print(json.dumps([
            {"index": 101, "sink": 1, "channel_map": "fl,fr,sl,sr,fc,lfe", "volume": {"front-left": {"value_percent": f"{v1}%"}}, "mute": m1, "properties": {"application.process.id": pid}},
            {"index": 102, "sink": 2, "channel_map": "fl,fr", "volume": {"front-left": {"value_percent": f"{v2}%"}}, "mute": m2, "properties": {"application.process.id": pid}},
        ]))
        sys.exit(0)

if args and args[0] == "set-sink-input-volume":
    idx, val = args[1], args[2]
    f = state / ("vol1" if idx == "101" else "vol2")
    cur = int(f.read_text().strip())
    if val.startswith("+"):
        cur += int(val[1:].rstrip("%"))
    elif val.startswith("-"):
        cur = max(0, cur - int(val[1:].rstrip("%")))
    else:
        cur = int(val.rstrip("%"))
    f.write_text(str(cur))
    sys.exit(0)

if args and args[0] == "set-sink-input-mute":
    idx, val = args[1], args[2]
    f = state / ("mute1" if idx == "101" else "mute2")
    if val == "toggle":
        f.write_text("0" if f.read_text().strip() == "1" else "1")
    else:
        f.write_text("1" if val in ("1", "true", "yes") else "0")
    sys.exit(0)
EOF

chmod +x "$DEMO_DIR/bin/"*

cd "$REPO_DIR"
export REPO_DIR DEMO_DIR
vhs "$REPO_DIR/demo/demo.tape"
echo "Generated $REPO_DIR/demo.gif"
