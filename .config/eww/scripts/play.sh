#!/bin/bash
if ! playerctl -p spotify status &>/dev/null; then
  hyprctl dispatch exec spotify >/dev/null
  for i in $(seq 1 30); do
    playerctl -p spotify status &>/dev/null && break
    sleep 0.5
  done
  sleep 1
  # Si viene de una playlist, mandar Spotify a los minimizados
  if [ -n "$1" ]; then
    hyprctl dispatch movetoworkspacesilent "special:min,class:(?i)spotify" >/dev/null
  fi
fi
if [ -n "$1" ]; then
  playerctl -p spotify open "$1"
else
  playerctl -p spotify play-pause
fi
