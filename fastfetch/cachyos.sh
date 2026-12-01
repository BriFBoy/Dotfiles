#!/bin/sh
install() {
  sudo pacman -S --noconfirm fastfetch
}

uninstall() {
  sudo pacman -Rns --noconfirm fastfetch
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
