#!/bin/bash

# 1. Definir las opciones que se mostrarán en el menú
# El emoji \n significa "nueva línea"
OPTIONS="📶 WiFi\n🌀 Bluetooth\n🔊 Audio\n🔔 Notificaciones\n Apagar"

# 2. Mostrar el menú Rofi
# - "echo" imprime las opciones
# - "|" (pipe) envía esas opciones a rofi
# - "rofi -dmenu" lee las opciones y las muestra como un menú
# - "-p" muestra un "prompt" o título
CHOSEN=$(echo -e "$OPTIONS" | rofi -dmenu -p "Centro de Control" \
-config ~/.config/rofi/config.rasi -theme ~/.config/rofi/theme.rasi)
# 3. Ejecutar una acción basada en la elección
case "$CHOSEN" in
    "📶 WiFi")
        nm-connection-editor
        ;;
    "🌀 Bluetooth")
        blueman-manager
        ;;
    "🔊 Audio")
        pavucontrol
        ;;
    "🔔 Notificaciones")
        dunstctl history-pop
        ;;
    " Apagar")
        wlogout
        ;;
esac
