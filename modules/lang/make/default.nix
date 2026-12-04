{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      mbake
      checkmake
    ];
  };
}
