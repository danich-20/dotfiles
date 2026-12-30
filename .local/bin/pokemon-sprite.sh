#!/bin/bash
DIR=~/.local/share/pokemon-sprites
printf '\e[?25l'
while true; do
  FILE=$(ls "$DIR"/*.gif | shuf -n 1)
  clear
  kitten icat --clear
  kitten icat --engine magick --align center "$FILE"
  sleep 60
done
