#!/usr/bin/env zsh

# Defensive programming
set -o errexit  # exit on non-zero status code
set -o nounset  # exit on uninitialised variables
set -o pipefail # propagate non-zero status codes through pipes
set -o xtrace   # Print commands and their arguments as they are executed

# Reference:
# * https://macos-defaults.com

# Show path bar in the bottom of the Finder windows
defaults write com.apple.finder "ShowPathbar" -bool "true" && killall Finder
