{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      gcc
      #clang
      #libclang
      clang-tools
      compiledb
      # TODO: This ships set-xcode-analyzer binary, which conflicts with the one from clang-tools. Find a way to avoid this conflict and enable clang-analyzer.
      # clang-analyzer
    ];
  };
}
