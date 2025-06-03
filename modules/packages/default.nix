{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Formatting
    nixfmt-rfc-style

    # General
    coreutils
    findutils
    git
    git-lfs
    jq
    expect
    openssl
    httpie
    zsh
    zsh-completions
    zsh-syntax-highlighting
    nano
    less

    # Neovim
    neovim
    luarocks-nix
    luajit
    stylua
    tree-sitter
    fzf
    ripgrep

    # Tmux
    tmux

    # Languages
    cargo
    rustc
    nodejs
  ];
}
