#!/bin/sh
install() {
  sudo pacman -S --noconfirm hyprland hyprland-guiutils
}

uninstall() {
  sudo pacman -Rns --noconfirm hyprland hyprland-guiutils
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
