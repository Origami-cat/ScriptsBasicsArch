#!/bin/bash
set -e

sudo pacman -S --noconfirm \
  amd-ucode \
  linux-firmware \
  nvidia-open \
  nvidia-utils \
  nvidia-prime \
  lib32-vulkan-icd-loader \
  vulkan-tools \
  pipewire \
  pipewire-alsa \
  pipewire-pulse \
  wireplumber \
  bluez \
  bluez-utils \
  brightnessctl \
  power-profiles-daemon \
  zram-generator

sudo systemctl enable bluetooth power-profiles-daemon

