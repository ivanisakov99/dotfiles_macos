{
  config,
  pkgs,
  lib,
  ...
}:
{
  # Auto upgrade Nix to the unstable version
  # https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/package-management/nix/default.nix#L284
  nix.package = pkgs.nixVersions.latest;
  nixpkgs.config.allowUnfree = true;

  nix.gc.automatic = true;

  #nix.settings = {
  #  # Enable flakes globally
  #  experimental-features = [
  #    "nix-command"
  #    "flakes"
  #  ];
  #};

  home.stateVersion = "24.11";

  # Home Manager managing home manager
  programs.home-manager.enable = true;

  home.username = config.username;
  home.homeDirectory = "${config.home_dir_prefix}/${config.username}";

  # NOTE: This rewrites cert variables on every regeneration, which causes issues when running in tmux
  #home.sessionVariables = {
  #  SSL_CERT_FILE = config.ca_bundle;
  #  NIX_SSL_CERT_FILE = config.ca_bundle;
  #  REQUESTS_CA_BUNDLE = config.ca_bundle;
  #};

  home.activation.customDirs =
    lib.hm.dag.entryAfter [ "installPackages" ] # Bash
      ''
        mkdir -pv -m 700 ${config.home.homeDirectory}/Developer
      '';

  imports = [
    ./modules
  ];
}
