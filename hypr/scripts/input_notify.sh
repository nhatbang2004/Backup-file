#!/bin/bash

# Kiểm tra trạng thái fcitx5
state=$(fcitx5-remote 2>/dev/null)

if [[ -z "$state" ]]; then
    notify-send "Input Method" "Fcitx5 not active"
    exit 1
fi

# Toggle
fcitx5-remote -t
sleep 0.05

im=$(fcitx5-remote -n)

case "$im" in
  keyboard-us) name="EN 🇺🇸" ;;
  unikey) name="VI 🇻🇳" ;;
  *) name="$im" ;;
esac

notify-send "Input Method" "$name"
