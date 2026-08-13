#!/bin/bash
set -e

choice=$(printf '%s\n' "Lock" "Logout" "Suspend" "Hibernate" "Reboot" "Shutdown" | rofi -dmenu -p "Power")
[ -z "$choice" ] && exit 0

case "$choice" in
    Lock)      hyprlock ;;
    Logout)    hyprctl dispatch 'hl.dsp.exit()' ;;
    Suspend)   systemctl suspend ;;
    Hibernate) systemctl hibernate ;;
    Reboot)    systemctl reboot ;;
    Shutdown)  systemctl poweroff ;;
esac
