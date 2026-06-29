{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      opencode
    ];

    file = {
      ".config/opencode/opencode.json".source = mkDotfilesSymlink "opencode/opencode.json";
    };
  };
}
