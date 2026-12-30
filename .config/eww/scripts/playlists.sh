#!/bin/bash
grep -v '^#' ~/.config/eww/playlists.txt | grep '|' | while IFS='|' read -r name link; do
  uri=$(echo "$link" | sed -E 's#https://open\.spotify\.com/([a-z]+)/([^?]+).*#spotify:\1:\2#')
  jq -n --arg n "$name" --arg u "$uri" '{name: $n, uri: $u}'
done | jq -s -c .
