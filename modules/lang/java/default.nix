{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      jdk
      gradle
      ant

      jdt-language-server
      lombok
      checkstyle
    ];

    file = {
      ".local/share/lombok".source = config.lib.file.mkOutOfStoreSymlink "${pkgs.lombok}";
      ".local/share/jdtls".source = config.lib.file.mkOutOfStoreSymlink "${pkgs.jdt-language-server}";

      ".config/checkstyle".source = config.mkDotfilesSymlink "checkstyle";
      ".config/eclipse".source = config.mkDotfilesSymlink "eclipse";
    };
  };
}
