#!/bin/bash
h=$((10#$(date +%H)))
if [ $h -lt 5 ]; then
  opts=("STILL UP, DANI?" "LATE NIGHT DIG, DANI" "THE FOSSILS ARE SLEEPING, DANI")
elif [ $h -lt 12 ]; then
  opts=("GOOD MORNING, DANI" "RISE AND SHINE, DANI" "TIME TO DIG IN, DANI")
elif [ $h -lt 18 ]; then
  opts=("GOOD AFTERNOON, DANI" "KEEP DIGGING, DANI" "HOPE IT'S GOING WELL, DANI")
else
  opts=("GOOD EVENING, DANI" "WINDING DOWN, DANI?" "NIGHT SHIFT, DANI")
fi
echo "${opts[RANDOM % ${#opts[@]}]}"
