#!/bin/sh
install() {
  sudo pacman -S --noconfirm fish
}

uninstall() {
  sudo pacman -Rns --noconfirm fish
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
