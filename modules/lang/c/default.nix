{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      gcc
      #clang
      #libclang
      clang-tools
      compiledb
      clang-analyzer
    ];
  };
}
