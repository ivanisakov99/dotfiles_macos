{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      cmake
      neocmakelsp
      cmake-format
      cmake-lint
    ];
  };
}
