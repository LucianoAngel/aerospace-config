#!/bin/bash

date=(
  icon.drawing=off
  label.font="$FONT:Semibold:9"
  label.color=$LABEL_COLOR
  label.padding_right=10 # Margen derecho para respirar en el contenedor
  y_offset=6
  width=0
  update_freq=60
  script='sketchybar --set $NAME label="$(date "+%a, %b %d")"'
  click_script="open -a Calendar.app"
)

clock=(
  icon.drawing=off
  label.font="$FONT:Bold:11"
  label.color=$LABEL_COLOR
  label.padding_right=10
  label.padding_left=0  # Separación entre el reloj y el ícono de batería
  y_offset=-6
  update_freq=10
  script='sketchybar --set $NAME label="$(date "+%I:%M %p")"'
  click_script="open -a Calendar.app"
)

sketchybar --add item date right \
           --set date "${date[@]}" \
           --subscribe date system_woke \
           --add item clock right \
           --set clock "${clock[@]}" \
           --subscribe clock system_woke