#!/bin/bash
set -e

theme=$(ls ~/.config/waybar/themes | rofi -dmenu -p "Desktop theme")
[ -z "$theme" ] && exit 0

WAYBAR_DIR="$HOME/.config/waybar"
for item in config.jsonc style.css modules tokens; do
	ln -sfn "themes/$theme/$item" "$WAYBAR_DIR/$item"
done
pkill -x waybar
setsid waybar >/dev/null 2>&1 &
disown

ln -sfn "$HOME/.config/hypr/themes/$theme/hyprlock.conf" "$HOME/.config/hypr/hyprlock.conf"
ln -sfn "$HOME/.config/wlogout/themes/$theme/style.css" "$HOME/.config/wlogout/style.css"
ln -sfn "$HOME/.local/share/rofi/themes/$theme.rasi" "$HOME/.local/share/rofi/themes/current.rasi"
ln -sfn "$HOME/.config/qt6ct/colors/$theme-dark.conf" "$HOME/.config/qt6ct/colors/current-dark.conf"

# hyprlock/wlogout/rofi/qt6ct all read their config fresh per-invocation,
# no reload needed - except already-running Qt apps, which won't pick up
# qt6ct's change until relaunched (Qt has no live theme-reload mechanism).
