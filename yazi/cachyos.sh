#!/bin/sh
install() {
  sudo pacman -S --noconfirm yazi
}

uninstall() {
  sudo pacman -Rns --noconfirm yazi
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
