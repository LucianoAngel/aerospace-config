#!/bin/bash

source "$CONFIG_DIR/icons.sh"

# Usamos networksetup en lugar de la antigua herramienta airport
SSID=$(networksetup -getairportnetwork en0 | awk -F': ' '{print $2}')

if [ "$SSID" = "" ] || [ "$SSID" = "You are not associated with an AirPort network." ]; then
  sketchybar --set $NAME label="Disconnected" icon=$WIFI_DISCONNECTED
else
  sketchybar --set $NAME label="$SSID" icon=$WIFI_CONNECTED
fi