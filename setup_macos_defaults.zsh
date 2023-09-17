#!/usr/bin/env zsh

# Reference:
# * https://macos-defaults.com

# Show path bar in the bottom of the Finder windows
defaults write com.apple.finder "ShowPathbar" -bool "true" && killall Finder
