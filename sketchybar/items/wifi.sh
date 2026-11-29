#!/bin/bash

POPUP_OFF="sketchybar --set wifi popup.drawing=off"

wifi=(
  icon.font="$FONT:Regular:14.0"
  icon.color=$WHITE
  label.drawing=off
  padding_right=0
  popup.align=right
  update_freq=5
  script="$PLUGIN_DIR/wifi.sh"
)

# Añadimos el ícono principal a la barra y luego los dos sub-ítems del menú emergente (SSID e IP)
sketchybar --add item wifi right \
           --set wifi "${wifi[@]}" \
           --subscribe wifi system_woke mouse.clicked mouse.exited.global \
           \
           --add item wifi.ssid popup.wifi \
           --set wifi.ssid icon=􀅴 \
                 label="SSID" \
                 icon.color=$WHITE \
                 label.color=$WHITE \
                 padding_left=8 \
                 padding_right=8 \
                 click_script="open 'x-apple.systempreferences:com.apple.preference.network?Wi-Fi';$POPUP_OFF" \
           \
           --add item wifi.ipaddress popup.wifi \
           --set wifi.ipaddress icon=􀆪 \
                 label="IP Address" \
                 icon.color=$WHITE \
                 label.color=$WHITE \
                 padding_left=8 \
                 padding_right=8 \
                 click_script="echo \"\$IP_ADDRESS\" | pbcopy;$POPUP_OFF"