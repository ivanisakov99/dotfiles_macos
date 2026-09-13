{ pkgs, ... }:
{
  programs.homebrew = {
    enable = pkgs.stdenv.hostPlatform.isDarwin;
  };
}
