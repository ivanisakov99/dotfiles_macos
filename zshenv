function exists() {
    # `command -v` is similar to `which`
    # https://stackoverflow.com/a/677212/1341838
    command -v "$1" >/dev/null 2>&1

    # More explicitly written:
    # command -v "$1" 1>/dev/null 2>/dev/null
}

source "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"

# vim: filetype=zsh
