#!/bin/sh
install() {
  sudo pacman -S --noconfirm starship
}

uninstall() {
  sudo pacman -Rns --noconfirm starship
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
