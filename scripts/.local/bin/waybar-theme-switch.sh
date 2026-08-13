#!/bin/bash
set -e

WAYBAR_DIR="$HOME/.config/waybar"
THEMES_DIR="$WAYBAR_DIR/themes"

theme=$(ls "$THEMES_DIR" | rofi -dmenu -p "Waybar theme")
[ -z "$theme" ] && exit 0

for item in config.jsonc style.css modules tokens; do
    ln -sfn "themes/$theme/$item" "$WAYBAR_DIR/$item"
done

pkill -x waybar
setsid waybar >/dev/null 2>&1 &
disown
