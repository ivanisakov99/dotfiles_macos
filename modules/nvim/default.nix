{ pkgs, config, ... }:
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
      ".config/nvim".source = config.mkDotfilesSymlink "nvim";
    };
  };
}
