BREW_PREFIX=
[ "$(uname -m)" = "x86_64" ] && BREW_PREFIX="/usr/local" || BREW_PREFIX="/opt/homebrew"
# Set PATH, MANPATH, etc., for Homebrew.
eval "$($BREW_PREFIX/bin/brew shellenv)"
