#!/bin/bash
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
if [[ $1 == toggle ]]; then
  state=on
  if [[ $(sketchybar --query calendar_date | jq -r '.geometry.drawing') == on ]]; then
    state=off
  fi
  sketchybar --set calendar_date drawing="$state" \
    --set volume label.drawing="$state" \
    --set bluetooth drawing="$state" \
    --set network label.drawing="$state"
  exit 0
fi
sketchybar --set clock label="$(date +%H:%M)" --set calendar_date label="$(date +'%m月%d日')"
