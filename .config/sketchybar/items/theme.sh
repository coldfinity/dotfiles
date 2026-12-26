#!/bin/bash
# Keep the audio slot stable as the number of sound waves changes.
symbol="SF Pro:Medium:15.0"
sketchybar --set apple icon.color="$TEXT" icon.font="SF Pro:Medium:19.0" icon.padding_right=8 \
  --set input_source label.font="$FONT_MONO" label.padding_left=6 label.padding_right=6 \
    background.drawing=on background.height=21 background.corner_radius=5 \
    background.color=0x19ffffff background.border_width=1 background.border_color=0x18ffffff \
  --set network icon.font="$symbol" icon.padding_left=14 icon.padding_right=0 \
    label.padding_left=5 label.drawing=off click_script="open 'x-apple.systempreferences:com.apple.Network-Settings.extension'" \
  --set bluetooth drawing=off icon.padding_left=12 \
  --set volume icon.font="$symbol" icon.width=22 icon.align=center padding_left=12 \
    icon.padding_left=0 icon.padding_right=0 label.padding_left=4 label.drawing=off \
    click_script="open 'x-apple.systempreferences:com.apple.Sound-Settings.extension'" \
  --set battery icon.font="SF Pro:Medium:16.0" icon.padding_left=12 icon.padding_right=5 \
    label.padding_right=14 click_script="open 'x-apple.systempreferences:com.apple.Battery-Settings.extension'"
