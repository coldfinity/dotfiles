#!/bin/bash
# Workspace and app events cover switches. Poll for same-app window changes.
sketchybar --add event aerospace_workspace_change \
  --add item workspace_watcher left \
  --set workspace_watcher drawing=off updates=on update_freq=5 \
  script="$PLUGIN_DIR/workspaces.sh" \
  --subscribe workspace_watcher aerospace_workspace_change front_app_switched system_woke display_change space_change
