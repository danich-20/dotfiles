#!/bin/bash
dir=~/Pictures/Screenshots
mkdir -p "$dir"
f="$dir/$(date +%F_%H-%M-%S).png"
if [ "$1" = "area" ]; then
  grim -g "$(slurp)" "$f" || exit 1
  msg="Area captured and copied"
else
  grim "$f" || exit 1
  msg="Full screen captured and copied"
fi
wl-copy < "$f"
notify-send -i "$f" -h "string:image-path:$f" "Screenshot" "$msg"
