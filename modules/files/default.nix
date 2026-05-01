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
    ".zlogin".source = mkDotfilesSymlink "zlogin";

    ".editorconfig".source = mkDotfilesSymlink "editorconfig";

    ".config/ghostty".source = mkDotfilesSymlink "ghostty";
  };
}
