#!/usr/bin/env bash
# Install / uninstall cachy-bootloader-switch on CachyOS (Arch-based)
# Author: LvBaos (https://github.com/LvBaos)
#
# Usage:  ./install.sh              build the package with makepkg and install it
#         ./install.sh uninstall    remove the package
set -euo pipefail

cd "$(dirname "$(readlink -f "$0")")"

if [[ $EUID -eq 0 ]]; then
  echo "Do not run this script as root/sudo. It will ask for sudo when needed." >&2
  exit 1
fi

if ! command -v pacman >/dev/null 2>&1; then
  echo "This script is for Arch/CachyOS only (pacman is required)." >&2
  exit 1
fi

case "${1:-install}" in
  install)
    [[ -d /sys/firmware/efi ]] || echo "WARNING: booted in BIOS/Legacy mode; the tool only works with UEFI."
    echo "==> Installing build tools (base-devel)..."
    sudo pacman -S --needed --noconfirm base-devel
    echo "==> Building and installing the package..."
    makepkg -si --noconfirm
    echo
    echo "Done! Open 'Bootloader Switcher' from your application menu, or run: cachy-bootloader-switch-gui"
    if ! command -v kdialog >/dev/null && ! command -v zenity >/dev/null; then
      echo "Neither kdialog nor zenity is installed. Install one to use the GUI:"
      echo "  sudo pacman -S kdialog    # KDE Plasma"
      echo "  sudo pacman -S zenity     # GNOME / others"
    fi
    ;;
  uninstall|remove)
    sudo pacman -Rns cachy-bootloader-switch
    ;;
  *)
    echo "Usage: $0 [install|uninstall]" >&2
    exit 1
    ;;
esac
