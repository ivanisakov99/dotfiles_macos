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
      ".local/share/lombok".source = config.lib.file.mkOutOfStoreSymlink "${pkgs.lombok}";
      ".local/share/jdtls".source = config.lib.file.mkOutOfStoreSymlink "${pkgs.jdt-language-server}";

      ".config/checkstyle".source = mkDotfilesSymlink "checkstyle";
      ".config/eclipse".source = mkDotfilesSymlink "eclipse";
    };
  };
}
