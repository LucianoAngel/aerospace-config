#!/bin/bash

spotify=(
  icon.font="$FONT:Regular:14.0"
  icon.color=$WHITE
  label.font="$FONT:Semibold:12.0"
  label.color=$WHITE
  label.max_chars=35       # Corta los nombres muy largos con "..." para proteger el notch
  padding_left=0
  padding_right=10
  update_freq=2            # Revisa la pista cada 2 segundos
  script="$PLUGIN_DIR/spotify.sh"
)

sketchybar --add item spotify right \
           --set spotify "${spotify[@]}" \
           --subscribe spotify system_woke mouse.clicked