#!/bin/bash

# CARPETA BASE
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

# Validar directorio
if [ ! -d "$WALLPAPER_DIR" ]; then
    notify-send "Error" "Directorio no encontrado: $WALLPAPER_DIR"
    exit 1
fi

# 1. Generar la lista recursiva (Subcarpetas)
# Entramos al directorio para que los nombres sean relativos (ej: "Anime/foto.jpg")
cd "$WALLPAPER_DIR"

list_wallpapers() {
    # 'find' busca en todas las subcarpetas archivos de imagen
    # 'sort' los ordena alfabéticamente
    find . -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | sort | while read -r file; do

        # Quitamos el "./" del principio para que se vea bonito (ej: "Anime/foto.jpg")
        filename="${file#./}"

        # Obtenemos la ruta absoluta para el icono y para aplicarlo después
        fullpath="$WALLPAPER_DIR/$filename"

        # Enviamos a Rofi: Nombre (con carpeta) + Icono (Ruta completa)
        echo -en "$filename\0icon\x1f$fullpath\n"
    done
}

# 2. Mostrar Rofi
# El output de Rofi será el nombre relativo (ej: "Anime/goku.jpg")
SELECTED=$(list_wallpapers | rofi -dmenu -i -show-icons -p "🖼️ Galería" -theme ~/.config/rofi/wallpaper.rasi)

# Si no seleccionas nada, salir
if [ -z "$SELECTED" ]; then
    exit 0
fi

# Construir la ruta completa de nuevo para usarla
FULL_PATH="$WALLPAPER_DIR/$SELECTED"

# 3. Aplicar cambios
notify-send "Aplicando..." "$SELECTED"

# Pywal (Ruta corregida)
$HOME/.local/bin/wal -q -i "$FULL_PATH"

# Hyprpaper
echo "preload = $FULL_PATH" > ~/.config/hypr/hyprpaper.conf
echo "wallpaper = , $FULL_PATH" >> ~/.config/hypr/hyprpaper.conf

killall hyprpaper
hyprpaper &

# Waybar
killall -SIGUSR2 waybar

notify-send "¡Listo!" "Tema aplicado"
