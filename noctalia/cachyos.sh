#!/bin/sh
install() {
  sudo pacman -S --noconfirm noctalia
  mkdir -p ~/Pictures/Wallpapers
}

uninstall() {
  sudo pacman -Rns --noconfirm noctalia
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
