Output "demo.gif"

Set Shell "bash"
Set FontSize 16
Set Width 1000
Set Height 560
Set Padding 20
Set Theme "Catppuccin Mocha"
Set WindowBar Colorful
Set Framerate 20
Set TypingSpeed 65ms

Hide
Type 'export PATH="$DEMO_DIR/bin:$REPO_DIR:$PATH" PS1="❯ "'
Enter
Type 'cd "$DEMO_DIR" && clear'
Enter
Sleep 400ms
Show

Sleep 600ms
Type "play-dual-audio movie.mkv"
Sleep 600ms
Enter
Sleep 1400ms

# Player selection (peek mpv, then pick VLC)
Down
Sleep 800ms
Up
Sleep 800ms
Enter
Sleep 1400ms

# Output 1: Track 1 (POR) -> Bluetooth Speaker, 70%
Sleep 500ms
Enter
Sleep 1400ms
Enter
Sleep 1000ms
Type "70%"
Sleep 800ms
Enter
Sleep 1400ms

# Output 2: Track 2 (ENG) -> Wired Headphones, 100%
Sleep 500ms
Enter
Sleep 1400ms
Enter
Sleep 1000ms
Enter
Sleep 2000ms

# Summary -> Start playback
Enter
Sleep 1800ms

# Live volume controls
Type "1"
Sleep 800ms
Type "1"
Sleep 900ms
Type "4"
Sleep 900ms
Type "m"
Sleep 1100ms
Type "m"
Sleep 1100ms

# Quit cleanly
Type "q"
Sleep 1200ms
