#!/bin/sh
install() {
  sudo pacman -S --noconfirm eza
}

uninstall() {
  sudo pacman -Rns --noconfirm eza
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
