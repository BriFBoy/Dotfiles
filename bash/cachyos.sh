#!/bin/sh
install() {
  sudo pacman -S --noconfirm bash
}

uninstall() {
  :
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
