#!/bin/bash

source "$CONFIG_DIR/colors.sh"

# Obtenemos la información de red sin usar la herramienta antigua 'airport'
CURRENT_WIFI="$(ipconfig getsummary en0)"
IP_ADDRESS="$(echo "$CURRENT_WIFI" | grep -o "ciaddr = .*" | sed 's/^ciaddr = //')"
SSID="$(echo "$CURRENT_WIFI" | grep -o "SSID : .*" | sed 's/^SSID : //' | tail -n 1)"

# Determinamos el ícono y color basado en la conexión
if [[ "$SSID" != "" ]]; then
  ICON_COLOR=$WHITE
  ICON=􀙇
else
  ICON_COLOR=$GREY
  ICON=􀙈
fi

render_bar_item() {
  sketchybar --set $NAME \
    icon.color=$ICON_COLOR \
    icon=$ICON
}

render_popup() {
  if [ "$SSID" != "" ]; then
    args=(
      --set wifi.ssid label="$SSID"
      --set wifi.ipaddress label="$IP_ADDRESS" click_script="printf \"$IP_ADDRESS\" | pbcopy; sketchybar --set wifi popup.drawing=off"
    )
  else
    args=(
      --set wifi.ssid label="No conectado"
      --set wifi.ipaddress label="Sin IP" click_script="sketchybar --set wifi popup.drawing=off"
    )
  fi

  sketchybar "${args[@]}" >/dev/null
}

update() {
  render_bar_item
  render_popup
}

popup() {
  sketchybar --set "$NAME" popup.drawing="$1"
}

case "$SENDER" in
"routine" | "forced" | "system_woke")
  update
  ;;
"mouse.clicked")
  popup toggle
  ;;
"mouse.exited.global")
  popup off
  ;;
esac