#!/bin/sh
install() {
  sudo pacman -S --needed --noconfirm git
}

uninstall() {
  :
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
