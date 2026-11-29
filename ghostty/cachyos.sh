#!/bin/sh
install() {
  sudo pacman -S --noconfirm ghostty
}

uninstall() {
  sudo pacman -Rns --noconfirm ghostty
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
