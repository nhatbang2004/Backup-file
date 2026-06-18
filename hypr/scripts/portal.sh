#!/bin/bash
sleep 2
# Kill hết các portal đang chạy ngầm bị lỗi
killall -9 xdg-desktop-portal-hyprland
killall -9 xdg-desktop-portal-gtk
killall -9 xdg-desktop-portal

# Cập nhật môi trường
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland
/usr/lib/xdg-desktop-portal-hyprland &

sleep 2
/usr/lib/xdg-desktop-portal &
