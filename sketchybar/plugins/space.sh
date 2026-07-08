#!/bin/bash

# Recibimos el número de espacio desde items/spaces.sh
SID=$1

update() {
  source "$CONFIG_DIR/colors.sh"
  COLOR=$BACKGROUND_2
  
  # Comparamos el SID de este item con el workspace activo de AeroSpace
  if [ "$SID" = "$FOCUSED_WORKSPACE" ]; then
    COLOR=$GREY
    sketchybar --set space.$SID icon.highlight=true \
                               label.highlight=true \
                               background.border_color=$COLOR
  else
    sketchybar --set space.$SID icon.highlight=false \
                               label.highlight=false \
                               background.border_color=$COLOR
  fi

  # Ejecutamos el script de Python para actualizar los iconos de las apps
  python3 "$CONFIG_DIR/plugins/space.py"
}

mouse_clicked() {
  # Comando de AeroSpace para cambiar de escritorio al hacer clic
  aerospace workspace $SID
}

case "$SENDER" in
  "mouse.clicked") mouse_clicked
  ;;
  "aerospace_workspace_change") update
  ;;
  *) 
    # Carga inicial si se reinicia SketchyBar
    FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)
    update
  ;;
esac