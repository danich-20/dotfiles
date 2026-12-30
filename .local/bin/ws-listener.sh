#!/bin/bash
SOCK="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"
abiertos=1
socat -U - UNIX-CONNECT:"$SOCK" | while read -r line; do
  case "$line" in
    workspace\>\>*)
      ws="${line#workspace>>}"
      if [ "$ws" = "files" ] && [ $abiertos -eq 1 ]; then
        eww close dashboard centro reproductor
        abiertos=0
      elif [ "$ws" != "files" ] && [ $abiertos -eq 0 ]; then
        eww open-many dashboard centro reproductor
        abiertos=1
      fi
      ;;
  esac
done
