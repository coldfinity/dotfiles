#!/bin/bash
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
source "$CONFIG_DIR/colors.sh"
source "$CONFIG_DIR/settings.sh"
set -o pipefail

# Keep the last good frame if AeroSpace is between updates.
spaces=$(aerospace list-workspaces --monitor all \
  --format '%{workspace}|%{monitor-appkit-nsscreen-screens-id}|%{workspace-is-focused}|%{workspace-is-visible}' 2>/dev/null | sort -n) || exit 0
[[ -n "$spaces" ]] || exit 0
windows=$(aerospace list-windows --all --format '%{workspace}|%{window-id}|%{app-name}' 2>/dev/null |
  sort -t'|' -k1,1n -k2,2n) || exit 0

# Rebuild only when membership or monitor assignment changes. The watcher
# stores both checksums so the five-second poll is idle on unchanged frames.
layout=$(printf '%s\n%s\n' "$(cut -d'|' -f1,2 <<< "$spaces")" "$windows" | cksum | cut -d' ' -f1)
focus=$(cksum <<< "$spaces" | cut -d' ' -f1)
previous=$(sketchybar --query workspace_watcher | jq -r '.label.value') || exit 0
[[ "$previous" == "$layout:$focus" ]] && exit 0
args=()
rebuild=false
if [[ "${previous%%:*}" != "$layout" ]]; then
  rebuild=true
  while IFS= read -r item; do
    [[ -n "$item" ]] && args+=(--remove "$item")
  done < <(sketchybar --query bar | jq -r '.items[] | select(startswith("wsgroup.") or startswith("wsitem."))' | sort)
fi

while IFS='|' read -r sid display focused visible; do
  [[ "$sid" =~ ^[0-9]+$ && "$display" =~ ^[0-9]+$ ]] || continue
  name="wsitem.$sid"
  occupied=false
  [[ $'\n'"$windows" == *$'\n'"$sid|"* ]] && occupied=true
  if $rebuild; then
    args+=(--add item "$name" left --set "$name" display="$display"
      icon="$sid" icon.font="$FONT_MONO" label.drawing=off
      icon.padding_left=9 icon.padding_right=7 padding_left=4
      click_script="aerospace workspace $sid")
    members=("$name")
    while IFS='|' read -r workspace wid app; do
      [[ "$workspace" == "$sid" && "$wid" =~ ^[0-9]+$ ]] || continue
      item="wsitem.$sid.$wid"
      members+=("$item")
      args+=(--add item "$item" left --set "$item" display="$display"
        icon.drawing=off label.drawing=off background.drawing=on
        background.color=0x00000000 background.image="app.$app" background.image.scale=0.55
        padding_left=1 padding_right=3 click_script="aerospace focus --window-id $wid")
    done <<< "$windows"
    if $occupied; then
      args+=(--set "$item" padding_right=9 --add bracket "wsgroup.$sid" "${members[@]}")
    fi
  fi

  color=$DIM
  fill=0x00000000
  draw=off
  if $occupied || [[ "$visible" == true ]]; then draw=on; fi
  [[ "$visible" == true ]] && color=$TEXT
  if [[ "$focused" == true ]]; then color=$ACCENT; fill=0x28c7add3; draw=on; fi
  target="$name"
  if $occupied; then target="wsgroup.$sid"; fi
  args+=(--set "$name" drawing="$draw" icon.color="$color"
    --set "$target" background.drawing=on background.color="$fill"
    background.height=28 background.corner_radius=14 background.border_width=0)
done <<< "$spaces"
sketchybar "${args[@]}" --set workspace_watcher label="$layout:$focus"
