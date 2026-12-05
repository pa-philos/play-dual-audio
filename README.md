# play-dual-audio

An interactive Linux CLI tool to play a single video file with **two simultaneous audio tracks** routed to **two different audio output devices** (e.g. dubbed audio on a Bluetooth speaker + original audio on wired headphones), using **VLC** or **mpv** on PipeWire / PulseAudio.

## Features

- **Automatic discovery** of all audio tracks in the video (`ffprobe`) and all available audio output devices (`pactl`).
- **Two player backends** (interactive menu, defaults to **VLC** when both are installed):
  - **VLC** (`--sout '#display' --sout-all`): spawns separate PulseAudio/PipeWire streams per track, automatically moves each stream to its chosen output, mutes any unused tracks, re-applies routing if VLC recreates streams on seek, and adjusts per-stream volume live.
  - **mpv** (`--lavfi-complex` + 4-channel virtual PipeWire sink): mixes both tracks into an isolated 4-channel quad stream (`FL/FR` -> Output 1, `RL/RR` -> Output 2) with zero channel bleed, optional per-output delay (ms) to compensate Bluetooth latency, and support for duplicating the same track to two outputs.
- **Arrow-key interactive menu** (`↑`/`↓`, `Enter`, or number keys) to pick player, audio tracks, output devices, and volumes.
- **Per-track initial volume** (accepts `100%`, `70%`, `0.7`, or `-6dB`).
- **Live terminal controls** while playing (`1`/`2` & `m` for Output 1, `3`/`4` & `n` for Output 2, `q` to quit).
- **Zero external Python dependencies** — uses only the Python 3 standard library.

## Requirements

- Linux with **PipeWire** (with `pipewire-pulse`) or **PulseAudio**
- Python 3.10+
- `ffprobe` (from `ffmpeg`)
- `pactl` (from `pulseaudio` / `libpulse`)
- At least one of:
  - `vlc`
  - `mpv` + `pw-link` (from `pipewire`)

## Installation

Clone the repository and symlink the script into `~/.local/bin` (make sure `~/.local/bin` is in your `PATH`):

```bash
git clone https://github.com/<your-username>/play-dual-audio.git
cd play-dual-audio
chmod +x play-dual-audio
ln -sf "$(pwd)/play-dual-audio" ~/.local/bin/play-dual-audio
```

## Usage

```bash
play-dual-audio "~/path/to/video.mkv"
```

Skip the player prompt with `-p` / `--player`:

```bash
play-dual-audio -p vlc "~/path/to/video.mkv"
play-dual-audio -p mpv "~/path/to/video.mkv"
```

Forward extra arguments directly to the player after `--`:

```bash
play-dual-audio "~/path/to/video.mkv" -- --fs --sub-file=subtitles.srt
```

### Live Controls

While the video is playing, you can adjust volumes directly in the terminal:

| Key | Action |
| --- | --- |
| `1` / `2` | Output 1 volume `-5%` / `+5%` |
| `m` | Mute / unmute Output 1 |
| `3` / `4` | Output 2 volume `-5%` / `+5%` |
| `n` | Mute / unmute Output 2 |
| `q` | Quit player and clean up |

## License

MIT
