BREW_PREFIX=''

if [[ "$(uname)" = *Darwin* ]]; then
    if [[ "$(uname -p)" = *arm* ]]; then
        BREW_PREFIX="/opt/homebrew"
    else
        BREW_PREFIX="/usr/local"
    fi
fi

if [ -d "$BREW_PREFIX" ]; then
    # Set PATH, MANPATH, etc., for Homebrew.
    eval "$($BREW_PREFIX/bin/brew shellenv)"
fi

SOURCE="${(%):-%N}" # For Bash, use "${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do # Resolve $SOURCE until the file is no longer a symlink
    DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
    SOURCE="$(readlink "$SOURCE")"
    # If $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
    [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
DOTFILES_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
export DOTFILES_DIR

# vim: filetype=zsh
