#!/bin/bash
choice=$(printf '󰌾  Lock\n󰒲  Suspend\n󰍃  Log out\n󰜉  Reboot\n󰐥  Shut down' | wofi --dmenu --prompt "Power")
case "$choice" in
  *Lock) hyprlock ;;
  *Suspend) systemctl suspend ;;
  *"Log out") hyprctl dispatch exit ;;
  *Reboot) systemctl reboot ;;
  *"Shut down") systemctl poweroff ;;
esac
