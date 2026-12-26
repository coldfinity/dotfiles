#!/bin/bash
# Show the connection type at a glance. Details are shared with the clock toggle.
source "$CONFIG_DIR/colors.sh"
interface=$(route -n get default 2>/dev/null | awk '/interface:/ { print $2; exit }')
color=$TEXT
case "$interface" in
  utun*|tun*|tap*|ppp*|ipsec*) icon=􀞚; label=VPN ;;
  en*)
    wifi=$(networksetup -listallhardwareports | awk '/Hardware Port: Wi-Fi/ {getline; print $2; exit}')
    if [[ "$interface" == "$wifi" ]]; then
      icon=􀙇; label=Wi-Fi
    else
      icon=􀤆; label=Ethernet
    fi ;;
  "") icon=􀙈; label=Offline; color=$ORANGE ;;
  *) icon=􀤆; label=Network ;;
esac
sketchybar --set "$NAME" icon="$icon" icon.color="$color" label="$label"
