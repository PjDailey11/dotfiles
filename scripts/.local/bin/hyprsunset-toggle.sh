#!/bin/sh
# Toggles hyprsunset off/on without touching hyprsunset.conf's schedule.
# hyprsunset has no client/toggle mode (v0.4.0) - killing it fully drops
# the CTM color manager (screen reverts to normal), and restarting it
# re-reads the config and re-applies whatever profile matches the
# current time.
if pgrep -x hyprsunset >/dev/null; then
	pkill -x hyprsunset
	notify-send "Night light off"
else
	setsid hyprsunset >/dev/null 2>&1 &
	disown
	notify-send "Night light on" "schedule resumed"
fi
