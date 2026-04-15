{ pkgs, ... }:
{
  programs.homebrew = {
    enable = pkgs.stdenv.isDarwin;
  };
}
