#!/usr/bin/env bash
rofi_theme="$HOME/.config/rofi/config-wallpaper.rasi"

if pidof rofi >/dev/null; then
  pkill rofi
fi

wallpapers_dir="$HOME/Pictures/Wallpapers"

selected_wallpaper=$(for a in "$wallpapers_dir"/*; do
  echo -en "$(basename "${a%.*}")\0icon\x1f$a\n"
done | rofi -dmenu -p " ")

image_fullname_path=$(find "$wallpapers_dir" -type f -name "$selected_wallpaper.*" | head -n 1)

matugen image "$image_fullname_path" --source-color-index $((RANDOM % 4)) #--lightness-dark 0.3
#matugen image "$image_fullname_path" --source-color-index 0 #--lightness-dark 0.3
