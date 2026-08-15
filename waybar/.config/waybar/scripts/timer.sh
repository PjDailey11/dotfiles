#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="$HOME/.cache/waybar-timer-end"
PID_FILE="$HOME/.cache/waybar-timer-pid"

status() {
  if [[ -f "$STATE_FILE" ]]; then
    local end now remaining
    end=$(cat "$STATE_FILE")
    now=$(date +%s)
    remaining=$(( end - now ))
    if (( remaining > 0 )); then
      printf '{"text": "\xe2\x8f\262 %02d:%02d", "class": "active", "tooltip": "Right-click to cancel"}\n' \
        $(( remaining / 60 )) $(( remaining % 60 ))
      return
    fi
    rm -f "$STATE_FILE" "$PID_FILE"
  fi
  printf '{"text": "\xe2\x8f\262", "tooltip": "Click to set a timer"}\n'
}

# "10m", "1h30m", "90s", or a bare number (seconds)
parse_duration() {
  local input="$1" h m s
  if [[ "$input" =~ ^[0-9]+$ ]]; then
    echo "$input"
    return
  fi
  h=$(grep -oP '\d+(?=h)' <<< "$input" || true)
  m=$(grep -oP '\d+(?=m)' <<< "$input" || true)
  s=$(grep -oP '\d+(?=s)' <<< "$input" || true)
  echo $(( ${h:-0} * 3600 + ${m:-0} * 60 + ${s:-0} ))
}

cancel() {
  if [[ -f "$PID_FILE" ]]; then
    kill "$(cat "$PID_FILE")" 2>/dev/null || true
  fi
  rm -f "$STATE_FILE" "$PID_FILE"
}

start() {
  local input seconds
  input=$(printf '5m\n10m\n15m\n25m\n30m\n45m\n1h\n' | rofi -dmenu -p "Timer" -mesg "Pick a preset or type a custom duration (10m, 1h30m, 90s)")
  [[ -z "$input" ]] && exit 0
  seconds=$(parse_duration "$input")
  [[ -z "$seconds" || "$seconds" -le 0 ]] && exit 0

  cancel

  echo $(( $(date +%s) + seconds )) > "$STATE_FILE"

  ( sleep "$seconds" &
    echo $! > "$PID_FILE"
    if wait; then
      notify-send "Timer" "Time's up!"
    fi
    rm -f "$STATE_FILE" "$PID_FILE" ) &
  disown
}

case "${1:-status}" in
  start) start ;;
  cancel) cancel ;;
  *) status ;;
esac
