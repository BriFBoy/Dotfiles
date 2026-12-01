#!/bin/sh
install() {
  sudo pacman -S --needed --noconfirm opencode
}

uninstall() {
  if pacman -Q opencode >/dev/null 2>&1; then
    sudo pacman -Rns --noconfirm opencode
  fi
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
