#!/bin/bash
source "$CONFIG_DIR/colors.sh"

BATT="$(pmset -g batt)"
PERCENT="$(printf '%s' "$BATT" | grep -Eo '[0-9]+%' | head -1 | tr -d '%')"

# A Mac mini or a desktop-mode machine reports no battery at all. Hide rather
# than draw a zero.
if [ -z "$PERCENT" ]; then
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

# SF Pro battery symbols, with a separate indicator for active charging.
COLOR=$TEXT
ICON_COLOR=$TEXT
if [[ "$BATT" == *"; charging;"* ]]; then
  ICON=􀢋
  ICON_COLOR=$ACCENT
else
  if (( PERCENT <= 10 )); then COLOR=$RED; ICON_COLOR=$RED
  elif (( PERCENT <= 20 )); then COLOR=$ORANGE; ICON_COLOR=$ORANGE
  fi
  if (( PERCENT < 13 )); then ICON=􀛪
  elif (( PERCENT < 38 )); then ICON=􀛩
  elif (( PERCENT < 63 )); then ICON=􀺶
  elif (( PERCENT < 88 )); then ICON=􀺸
  else ICON=􀛨
  fi
fi

sketchybar --set "$NAME" drawing=on icon="$ICON" icon.color="$ICON_COLOR" \
  label="$PERCENT%" label.color="$COLOR"
