#!/bin/sh
# Renders a theme slot via matugen. Usage:
#   matugen-render-theme.sh <theme-name> <matugen-source-subcommand-and-args...>
# e.g. matugen-render-theme.sh mono color hex 6a6a6a
#      matugen-render-theme.sh wallpaper image /path/to/img.jpg
#
# Never pass "nova" as <theme-name> - nova is the hand-tuned baseline and
# must never be regenerated/overwritten by this script.

theme="$1"
shift
[ -n "$theme" ] && [ "$#" -gt 0 ] || {
	echo "usage: matugen-render-theme.sh <theme-name> <matugen source args...>" >&2
	exit 1
}
if [ "$theme" = "nova" ]; then
	echo "refusing to render into the 'nova' theme slot - it's hand-tuned, not generated" >&2
	exit 1
fi

wallpaper="$(hyprctl hyprpaper listactive | awk '{print $2}' | head -1)"

tpl="$HOME/.config/matugen/config.toml.tpl"
cfg="$(mktemp --suffix=.toml)"
trap 'rm -f "$cfg"' EXIT
sed "s#__THEME__#$theme#g" "$tpl" >"$cfg"

matugen "$@" -c "$cfg" -m dark --import-json-string "{\"wallpaper\":\"$wallpaper\"}"
