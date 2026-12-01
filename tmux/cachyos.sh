#!/bin/sh
install() {
  sudo pacman -S --needed --noconfirm tmux
}

uninstall() {
  if pacman -Q tmux >/dev/null 2>&1; then
    sudo pacman -Rns --noconfirm tmux
  fi
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
