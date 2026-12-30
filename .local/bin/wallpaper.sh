#!/bin/bash
DIR=~/.config/themes/current
pkill swaybg; pkill mpvpaper
for ext in mp4 webm gif; do
  if [ -f "$DIR/wallpaper.$ext" ]; then
    exec mpvpaper -o "no-audio loop panscan=1.0" ALL "$DIR/wallpaper.$ext"
  fi
done
exec swaybg -i "$DIR/wallpaper.jpg" -m fill
