#!/usr/bin/env zsh

# Defensive programming
set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialised variables
set -o pipefail # propagate non-zero status codes through pipes
#set -o xtrace   # Print commands and their arguments as they are executed

# Source Brew variables (if available)
source "$HOME/.zprofile"

if exists brew; then
  echo "brew exists, skipping install"
else
  echo "brew doesn't exist, continuing with install"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Source Brew variables again (on a new installation this should pull in the necessary variables)
  source "$HOME/.zprofile"
fi

# TODO: Keep an eye out for a different `--no-quarantine` solution.
#  Currently, you can't do `brew bundle --no-quarantine` as an option.
#  It's currently exported in zshrc:
#  export HOMEBREW_CASK_OPTS="--no-quarantine"
#  https://github.com/Homebrew/homebrew-bundle/issues/474

echo "Setting up completions..."
rm -f "$HOME/.zcompdump"
chmod -R go-w "$HOMEBREW_PREFIX/share"
chmod -R go-w "$HOMEBREW_PREFIX/share/zsh"

echo "Running brew doctor..."
brew doctor

echo "Installing Brew packages..."
brew bundle --verbose
