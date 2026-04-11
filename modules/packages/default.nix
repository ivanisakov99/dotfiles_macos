{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Formatting
    nixfmt-rfc-style

    # General
    coreutils
    findutils
    jq
    expect
    openssl
    httpie
    zsh
    zsh-completions
    zsh-syntax-highlighting
    nano
    less

    # Tmux
    tmux

    # Languages
    cargo
    rustc
    nodejs
  ];
}
