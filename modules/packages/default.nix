{ pkgs, ... }:
{
  home.packages = with pkgs; [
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

    # Languages
    cargo
    rustc
    nodejs
  ];
}
