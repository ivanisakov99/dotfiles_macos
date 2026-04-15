{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      pyenv
      python3

      pyright
      isort
      black
      pylint
    ];

    file = {
      ".config/black".source = mkDotfilesSymlink "black/black.toml";
      ".config/pylintrc".source = mkDotfilesSymlink "pylint/pylintrc.toml";
    };
  };
}
