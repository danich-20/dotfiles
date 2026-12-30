#!/bin/bash
playerctl -p spotify --follow metadata mpris:artUrl 2>/dev/null | while read -r url; do
  rm -f /tmp/eww-cover-*.jpg
  if [ -n "$url" ]; then
    file="/tmp/eww-cover-$(date +%s).jpg"
    curl -s "$url" -o "$file" && echo "$file"
  else
    echo ""
  fi
done
