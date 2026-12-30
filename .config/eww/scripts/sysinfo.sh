#!/bin/bash
os=$(. /etc/os-release; echo "$NAME $VERSION_ID")
kernel=$(uname -r | cut -d- -f1,2)
up=$(uptime -p | sed -E 's/up //; s/ days?/d/; s/ hours?/h/; s/ minutes?/m/; s/,//g')
cpu=$(grep -m1 'model name' /proc/cpuinfo | grep -oE 'i[3579]-[0-9A-Z]+')
mem=$(free -h | awk '/Mem:/ {print $3" / "$2}')
echo "$USER@$(hostname)"
echo "────────────────"
printf '%-7s %s\n' "OS" "$os" "Kernel" "$kernel" "Uptime" "$up" "WM" "Hyprland" "CPU" "$cpu" "Memory" "$mem"
