{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # General
    coreutils
    findutils
    # NOTE: Needed for resurrect-hook-post-save-all
    gnused

    jq
    expect
    openssl
    httpie
    zsh
    zsh-completions
    zsh-syntax-highlighting
    nano
    dos2unix
    btop
    htop
  ];
}
