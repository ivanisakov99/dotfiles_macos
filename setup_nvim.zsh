#!/usr/bin/env zsh

echo "Installing packer"
git clone --depth 1 https://github.com/wbthomason/packer.nvim \
  "$HOME"/.local/share/nvim/site/pack/packer/start/packer.nvim
