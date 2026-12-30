#!/bin/bash
THEMES=~/.config/themes
THEME="$1"

if [ -z "$THEME" ]; then
  THEME=$(ls "$THEMES" | grep -v '^current$' | wofi --dmenu --prompt "Tema")
fi
[ -z "$THEME" ] && exit 0
[ -d "$THEMES/$THEME" ] || { echo "No existe: $THEME"; exit 1; }

ln -sfn "$THEMES/$THEME" "$THEMES/current"
hyprctl reload
pkill -SIGUSR2 waybar
pkill -SIGUSR1 kitty
hyprctl dispatch exec ~/.local/bin/wallpaper.sh

# Generar CSS de wofi desde la plantilla
TEMPLATE=~/.config/wofi/style.template.css
OUT=~/.config/wofi/style.css
cp "$TEMPLATE" "$OUT"
while read -r _ name value; do
  value="${value%;}"
  sed -i "s/@$name\b/$value/g" "$OUT"
done < <(grep '@define-color' "$THEMES/current/waybar.css")

# Colores de eww
grep '@define-color' "$THEMES/current/waybar.css" | sed -E 's/@define-color ([a-z0-9]+) (.*);/$\1: \2;/' > ~/.config/eww/_colors.scss
eww reload 2>/dev/null
makoctl reload 2>/dev/null
