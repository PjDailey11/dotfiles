#!/bin/sh
# Opt-in: regenerates the "wallpaper" theme slot from the current wallpaper.
# Never applies automatically - pick "wallpaper" in desktop-theme-switch.sh
# afterwards if you want to use it. Never touches nova or any other theme.
set -e

wallpaper="$(hyprctl hyprpaper listactive | awk '{print $2}' | head -1)"
[ -n "$wallpaper" ] || { echo "no active wallpaper found" >&2; exit 1; }

~/.local/bin/matugen-render-theme.sh wallpaper image "$wallpaper" --prefer saturation

matugen image "$wallpaper" -c ~/.config/matugen/config-waybar-wallpaper.toml -m dark --prefer saturation
cp ~/dotfiles/waybar/.config/waybar/themes/nova/config.jsonc \
	~/dotfiles/waybar/.config/waybar/themes/wallpaper/config.jsonc

notify-send "Theme regenerated" "Run the desktop theme switcher and pick 'wallpaper' to apply"
