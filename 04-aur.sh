#!/bin/bash
set -e

# NO ejecutar como root
if [[ "$EUID" -eq 0 ]]; then
  echo "No ejecutes este script como root"
  exit 1
fi

# Instalar yay si no existe
if ! command -v yay &>/dev/null; then
  echo "==> yay no encontrado, instalando..."

  cd /tmp
  git clone https://aur.archlinux.org/yay.git
  cd yay
  makepkg -si --noconfirm
else
  echo "==> yay ya está instalado"
fi

# Paquetes AUR
yay -S --noconfirm \
  brave-bin \
  onlyoffice-bin \
  visual-studio-code-bin \
  ttf-iosevka \
  proton-vpn-gtk-app

