{ config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home.file = {
    # Load order (with respective /etc ones preceding)
    ".zshenv".source = mkDotfilesSymlink "zshenv";
    ".zprofile".source = mkDotfilesSymlink "zprofile";
    ".zshrc".source = mkDotfilesSymlink "zshrc";

    ".gitconfig".source = mkDotfilesSymlink "gitconfig";
    ".gitignore_global".source = mkDotfilesSymlink "gitignore_global";

    ".editorconfig".source = mkDotfilesSymlink "editorconfig";

    ".tmux.conf".source = mkDotfilesSymlink "tmux/tmux.conf";

    ".config/nvim".source = mkDotfilesSymlink "nvim";

    ".Brewfile".source = mkDotfilesSymlink "Brewfile";

    ".config/ghostty".source = mkDotfilesSymlink "ghostty";
  };
}
