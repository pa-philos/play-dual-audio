# play-dual-audio

Play a single video with **two audio tracks at the same time**, each routed to a **different output device** on Linux (PipeWire / PulseAudio).

> Example: dubbed audio on a Bluetooth speaker + original audio on wired headphones — in sync, from one command.

![Demo](https://raw.githubusercontent.com/PA-Philos/play-dual-audio/assets/demo.gif)

## Install

```bash
git clone https://github.com/PA-Philos/play-dual-audio.git
cd play-dual-audio
chmod +x play-dual-audio
ln -sf "$(pwd)/play-dual-audio" ~/.local/bin/play-dual-audio
```

<details>
<summary>Requirements</summary>

- Linux with **PipeWire** (`pipewire-pulse`) or **PulseAudio**
- Python 3.10+
- `ffprobe` (`ffmpeg`) and `pactl` (`libpulse`)
- **VLC** and/or **mpv** (mpv also needs `pw-link` from `pipewire`)

</details>

## Usage

```bash
play-dual-audio "~/path/to/video.mkv"
```

An arrow-key menu (`↑`/`↓`, `Enter`) lets you pick:
1. **Player** — VLC *(default)* or mpv
2. **Output 1 & Output 2** — audio track, output device, initial volume (`100%`, `70%`, `-6dB`), and optional Bluetooth delay (mpv)

### Flags

```bash
play-dual-audio -p vlc video.mkv                    # skip player prompt
play-dual-audio -p mpv video.mkv                    # force mpv
play-dual-audio video.mkv -- --fs --sub-file=en.srt # forward args to player
play-dual-audio --check-update                      # check GitHub Releases (read-only)
```

### Live Controls

While the video is playing, adjust volumes right in the terminal:

| Keys | Action |
| --- | --- |
| `1` / `2` / `m` | Output 1: `-5%` / `+5%` / mute |
| `3` / `4` / `n` | Output 2: `-5%` / `+5%` / mute |
| `q` | Quit and clean up |

## VLC vs mpv

| | VLC *(default)* | mpv |
| --- | --- | --- |
| **How it works** | Separate audio stream per track | 4-channel virtual PipeWire sink |
| **Full player GUI** | Yes | Minimal OSD |
| **Bluetooth delay (ms)** | No | Yes |
| **Same track on 2 outputs** | No | Yes |

## License

[MIT](LICENSE)
