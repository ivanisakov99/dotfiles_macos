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
    dos2unix

    # Languages
    nodejs
  ];
}
