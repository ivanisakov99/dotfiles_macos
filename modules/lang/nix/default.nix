{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Formatting
    nixfmt-rfc-style
  ];
}
