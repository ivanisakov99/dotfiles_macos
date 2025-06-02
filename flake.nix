{
  description = "Ivan's system configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
    }:
    {
      # Build darwin flake using:
      # $ darwin-rebuild switch --flake .#macbook
      darwinConfigurations = {
        "macbook" = nix-darwin.lib.darwinSystem {
          modules = [
            ./darwin-configuration.nix
          ];
          specialArgs = { inherit self; };
        };
      };
    };
}
