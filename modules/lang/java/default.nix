{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      jdk
      gradle

      jdt-language-server
      lombok
      checkstyle
    ];
  };
}
