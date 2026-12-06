{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      git
      git-lfs

      delta

      pre-commit
    ];

    file = {
      ".gitconfig".source = config.mkDotfilesSymlink "gitconfig";
      ".gitignore_global".source = config.mkDotfilesSymlink "gitignore_global";
    };
  };
}
