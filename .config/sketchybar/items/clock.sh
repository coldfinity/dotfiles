#!/bin/bash
# The clock toggles extra status details without opening a separate window.
sketchybar --add item clock right \
  --set clock icon.drawing=off label.color="$TEXT" label.font="Geist Mono:Medium:15.0" \
  label.padding_left=14 label.padding_right=0 update_freq=5 \
  script="$PLUGIN_DIR/clock.sh" click_script="$PLUGIN_DIR/clock.sh toggle" \
  --subscribe clock system_woke \
  --add item calendar_date right \
  --set calendar_date drawing=off icon.drawing=off label.color="$GREY" \
  label.font="$FONT_TEXT" label.padding_left=10 click_script="$PLUGIN_DIR/clock.sh toggle" \
  --add item time_divider right \
  --set time_divider icon.drawing=off label.drawing=off width=1 padding_left=0 \
  background.drawing=on background.height=14 background.color=0x36ffffff
