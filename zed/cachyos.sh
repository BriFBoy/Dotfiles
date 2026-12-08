#!/bin/sh
install() {
  sudo pacman -S --noconfirm zed
}

uninstall() {
  sudo pacman -Rns --noconfirm zed
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
