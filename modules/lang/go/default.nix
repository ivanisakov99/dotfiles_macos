{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      go

      gopls

      gofumpt
      # For `goimports`
      (lib.hiPrio gotools)

      golangci-lint

      delve
    ];
  };
}
