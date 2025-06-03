#!/usr/bin/env bash

set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialized variable
set -o pipefail # propagate non-zero status codes through pipes

if [ ! -f "$HOME"/.config/nix/nix.conf ]; then
  echo "Creating Nix configuration file"
  mkdir -pv "$HOME"/.config/nix
  echo "experimental-features = nix-command flakes" > "$HOME"/.config/nix/nix.conf
else
  echo "Nix configuration file already created"
fi

echo "Installing nix-darwin"
sudo nix run nix-darwin --extra-experimental-features "nix-command flakes" -- switch --flake .#macbook

echo "Installing home-manager"
nix run home-manager -- switch --flake .#macbook -b backup
