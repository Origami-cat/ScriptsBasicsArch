#!/bin/bash
set -e

sudo pacman -Syu --noconfirm

sudo pacman -S --noconfirm \
  base-devel \
  linux-headers \
  networkmanager \
  iwd \
  ufw \
  reflector \
  git \
  man-db \
  man-pages \
  sudo

sudo systemctl enable NetworkManager iwd ufw

