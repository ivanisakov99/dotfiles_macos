#!/usr/bin/env bash

set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialized variable
set -o pipefail # propagate non-zero status codes through pipes

if ! command -v nix >/dev/null 2>&1; then
  echo "Installing Nix"
  sh <(curl -L https://nixos.org/nix/install)
else
  echo "Nix already installed"
fi

if [ ! -f "$HOME"/.config/nix/nix.conf ]; then
  echo "Creating Nix configuration file"
  mkdir -pv "$HOME"/.config/nix
  echo "experimental-features = nix-command flakes" > "$HOME"/.config/nix/nix.conf
else
  echo "Nix configuration file already created"
fi
