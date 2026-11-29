#!/bin/bash

source "$CONFIG_DIR/colors.sh"

# 1. FUNCIÓN PARA MANEJAR LOS CLICS
mouse_clicked() {
  if [ "$BUTTON" = "right" ]; then
    # Clic derecho = Siguiente canción
    osascript -e 'tell application "Spotify" to next track'
  else
    # Clic izquierdo = Pausar / Reproducir
    osascript -e 'tell application "Spotify" to playpause'
  fi
}

# 2. FUNCIÓN PARA ACTUALIZAR LA INTERFAZ
update() {
  # Verifica si Spotify está abierto en segundo plano (para no forzarlo a abrirse si está cerrado)
  RUNNING=$(osascript -e 'if application "Spotify" is running then return 0')
  if [ "$RUNNING" == "" ]; then
    sketchybar --set $NAME drawing=off
    exit 0
  fi

  # Verifica si está pausado, reproduciendo o detenido
  PLAYER_STATE=$(osascript -e 'tell application "Spotify" to player state')

  if [ "$PLAYER_STATE" == "stopped" ]; then
    sketchybar --set $NAME drawing=off
    exit 0
  fi

  # Obtiene los datos de la pista
  TRACK=$(osascript -e 'tell application "Spotify" to name of current track')
  ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track')

  # Asigna el ícono nativo de macOS según el estado
  if [ "$PLAYER_STATE" == "playing" ]; then
    ICON=􀊯  # Ícono de pausa
  else
    ICON=􀊊  # Ícono de play
  fi

  # Dibuja la actualización en la barra
  sketchybar --animate tanh 10 \
             --set $NAME drawing=on \
                         icon="$ICON" \
                         label="$ARTIST: $TRACK"
}

# 3. ENRUTADOR DE EVENTOS
case "$SENDER" in
  "mouse.clicked") mouse_clicked
  ;;
  *) update
  ;;
esac