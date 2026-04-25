{ config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    file = {
      ".ssh/config".source = mkDotfilesSymlink "ssh/config";
    };
  };
}
