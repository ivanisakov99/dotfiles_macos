#!/usr/bin/env bash

set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialized variable
set -o pipefail # propagate non-zero status codes through pipes

echo "Installing nix-darwin"
sudo nix run nix-darwin --extra-experimental-features "nix-command flakes" -- switch --flake .#macbook

echo "Installing home-manager"
nix run home-manager -- switch --flake .#macbook -b backup
