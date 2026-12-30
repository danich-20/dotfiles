#!/bin/bash
while true; do
  t=$EPOCHREALTIME
  s=${t%.*}
  ms=${t#*.}
  printf '%(%H:%M:%S)T:%s\n' "$s" "${ms:0:3}"
  sleep 0.05
done
