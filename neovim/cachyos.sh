#!/bin/sh
install() {
  sudo pacman -S --needed --noconfirm neovim
}

uninstall() {
  if pacman -Q neovim >/dev/null 2>&1; then
    sudo pacman -Rns --noconfirm neovim
  fi
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
