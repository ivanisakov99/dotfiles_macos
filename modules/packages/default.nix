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

    # Languages
    cargo
    rustc
    nodejs
  ];
}
