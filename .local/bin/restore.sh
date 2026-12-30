#!/bin/bash
ws=$(hyprctl activeworkspace -j | jq -r .id)
mapfile -t lines < <(hyprctl clients -j | jq -r '.[] | select(.workspace.name=="special:min") | "\(.address)|\(.class): \(.title)"')
[ ${#lines[@]} -eq 0 ] && exit 0
choice=$(printf '%s\n' "${lines[@]}" | cut -d'|' -f2- | wofi --dmenu --prompt "Restore")
[ -z "$choice" ] && exit 0
for l in "${lines[@]}"; do
  if [ "${l#*|}" = "$choice" ]; then addr="${l%%|*}"; break; fi
done
hyprctl dispatch movetoworkspace "$ws,address:$addr"
