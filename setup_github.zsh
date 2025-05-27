#!/usr/bin/env zsh

# Defensive programming
set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialised variables
set -o pipefail # propagate non-zero status codes through pipes
#set -o xtrace   # Print commands and their arguments as they are executed

source "$HOME/.zprofile"

# Reference: https://cli.github.com
if ! gh auth status &>/dev/null; then
  echo "Setting up GitHub CLI, and SSH key..."
  gh auth login --git-protocol 'ssh' --web
else
  echo "GitHub CLI, and SSH key are setup"
fi
