{ pkgs, ... }:
{
  programs.opencode = {
    enable = pkgs.stdenv.isDarwin;
  };
}
