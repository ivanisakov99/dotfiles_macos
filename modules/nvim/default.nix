{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      neovim
      luarocks-nix
      luajit
      stylua
      tree-sitter
      fzf
      ripgrep
      fd
    ];

    file = {
      ".config/nvim".source = mkDotfilesSymlink "nvim";
    };
  };
}
