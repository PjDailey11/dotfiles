#!/bin/bash
set -e

cat <<'EOF' | rofi -dmenu -p "Keybinds" -no-custom
SUPER + T            Terminal (kitty)
SUPER + Q            Close window
SUPER + F / E        File manager
SUPER + B            Browser
SUPER + M            Music
SUPER + Space        App launcher
SUPER + R            App launcher
SUPER + V            Clipboard history
SUPER + P            Pseudo-tile
SUPER + S            Scratchpad toggle
SUPER + /            Show this cheatsheet
SUPER + .            Emoji / glyph picker
SUPER + hjkl         Focus window
SUPER + 1-0          Switch workspace
SUPER + scroll       Switch workspace
SUPER + LMB drag     Move window
SUPER + RMB drag     Resize window
SUPER CTRL + P       Quick screenshot region to clipboard
SUPER SHIFT + Space  Run launcher
SUPER SHIFT + L      Lock screen
SUPER SHIFT + Q      Power menu
SUPER SHIFT + T      Toggle floating
SUPER SHIFT + F      Toggle fullscreen
SUPER SHIFT + P      Screenshot region, annotate, copy
SUPER SHIFT + W      Switch desktop theme
SUPER SHIFT + G      Regenerate theme from wallpaper
SUPER SHIFT + V      Toggle vibrance shader
SUPER SHIFT + N      Toggle night light (hyprsunset)
SUPER SHIFT + hjkl   Move window
SUPER SHIFT + 1-0    Move window to workspace
SUPER SHIFT + S      Move window to scratchpad
CTRL SHIFT + Esc     Task manager
EOF
