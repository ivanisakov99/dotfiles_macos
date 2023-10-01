#!/usr/bin/env zsh

# Defensive programming
set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialised variables
set -o pipefail # propagate non-zero status codes through pipes
set -o xtrace   # Print commands and their arguments as they are executed

# Installation unnecessary; it's in the Brewfile.

NEW_SHELL="$HOMEBREW_PREFIX/bin/zsh"

# https://stackoverflow.com/a/4749368/1341838
if grep -Fxq "$NEW_SHELL" '/etc/shells'; then
  echo "$NEW_SHELL already exists in /etc/shells"
else
  # echo "Enter superuser (sudo) password to edit /etc/shells"
  echo "$NEW_SHELL" | sudo tee -a '/etc/shells' >/dev/null
fi

if [ "$SHELL" = "$NEW_SHELL" ]; then
  echo "\$SHELL is already $NEW_SHELL"
else
  echo "Enter user password to change login shell"
  chsh -s "$NEW_SHELL"
fi

if sh --version | grep -q zsh; then
  echo '/private/var/select/sh already linked to /bin/zsh'
else
  echo "Enter superuser (sudo) password to symlink sh to zsh"
  # Looked cute, might delete later, idk
  sudo ln -sfv /bin/zsh /private/var/select/sh

  # I'd like for this to work instead.
  # sudo ln -sfv $NEW_SHELL /private/var/select/sh
fi
