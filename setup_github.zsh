#!/usr/bin/env zsh

# Reference: https://cli.github.com
if ! gh auth status &>/dev/null; then
  echo "Setting up GitHub CLI, and SSH key..."
  gh auth login --git-protocol 'ssh' --web
else
  echo "GitHub CLI, and SSH key are setup"
fi
