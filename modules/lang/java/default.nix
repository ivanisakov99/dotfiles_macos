{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      jdk
      gradle

      jdt-language-server
      lombok
      checkstyle
    ];

    file = {
      ".config/checkstyle".source = mkDotfilesSymlink "checkstyle";
      ".config/eclipse".source = mkDotfilesSymlink "eclipse";
    };
  };
}
