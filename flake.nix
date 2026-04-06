{
  description = "Ivan's system configuration flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
    }:
    {
      homeConfigurations = {
        # Build home flake using:
        # $ nix run home-manager -- switch --flake .#macbook
        "macbook" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages."aarch64-darwin";
          modules = [
            ./home.nix
          ];
        };
      };

      # Build darwin flake using:
      # $ sudo darwin-rebuild switch --flake .#macbook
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
