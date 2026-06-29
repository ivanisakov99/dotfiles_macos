{ config, ... }:
{
  home.file = {
    # Load order (with respective /etc ones preceding)
    ".zshenv".source = config.mkDotfilesSymlink "zshenv";
    ".zprofile".source = config.mkDotfilesSymlink "zprofile";
    ".zshrc".source = config.mkDotfilesSymlink "zshrc";
    ".zlogin".source = config.mkDotfilesSymlink "zlogin";

    ".editorconfig".source = config.mkDotfilesSymlink "editorconfig";

    ".config/ghostty".source = config.mkDotfilesSymlink "ghostty";
  };
}
