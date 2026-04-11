{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      git
      git-lfs
    ];

    file = {
      ".gitconfig".source = mkDotfilesSymlink "gitconfig";
      ".gitignore_global".source = mkDotfilesSymlink "gitignore_global";
    };
  };
}
