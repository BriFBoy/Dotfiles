#!/bin/sh
install() {
  sudo dnf -y install tmux
}

uninstall() {
  sudo dnf -y remove tmux
}

if [ "$1" = "install" ]; then
  install
elif [ "$1" = "uninstall" ]; then
  uninstall
fi
