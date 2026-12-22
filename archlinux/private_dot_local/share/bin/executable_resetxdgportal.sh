#!/usr/bin/env bash
sleep 1
systemctl --user stop xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-desktop-portal-termfilechooser 2>/dev/null || true
killall xdg-desktop-portal-hyprland xdg-desktop-portal-gnome xdg-desktop-portal-kde xdg-desktop-portal-lxqt xdg-desktop-portal-wlr xdg-desktop-portal-gtk xdg-desktop-portal-termfilechooser xdg-desktop-portal 2>/dev/null || true
sleep 1
systemctl --user start xdg-desktop-portal-hyprland
sleep 1
systemctl --user start xdg-desktop-portal
