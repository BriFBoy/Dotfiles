#!/bin/sh
disable_if_enabled() {
  if sudo systemctl is-enabled "$1" >/dev/null 2>&1; then
    sudo systemctl disable "$1"
  fi
}

enable_if_disabled() {
  if ! sudo systemctl is-enabled "$1" >/dev/null 2>&1; then
    sudo systemctl enable "$1"
  fi
}

install() {
  sudo pacman -S --noconfirm ly
  # ly takes over tty1; step down any display manager that owns it.
  for dm in sddm greetd lightdm gdm; do
    disable_if_enabled "$dm.service"
  done
  sudo systemctl enable ly@tty1.service
  disable_if_enabled getty@tty1.service
}

uninstall() {
  disable_if_enabled ly@tty1.service
  enable_if_disabled getty@tty1.service
  if sudo pacman -Qq ly >/dev/null 2>&1; then
    sudo pacman -Rns --noconfirm ly
  fi
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
