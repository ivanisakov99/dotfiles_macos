{ config, ... }:
{
  home.stateVersion = "24.11";

  # Home Manager managing home manager
  programs.home-manager.enable = true;

  home.username = config.username;
  home.homeDirectory = "${config.home_dir_prefix}/${config.username}";

  home.sessionVariables = {
    SSL_CERT_FILE = config.ca_bundle;
    NIX_SSL_CERT_FILE = config.ca_bundle;
    REQUESTS_CA_BUNDLE = config.ca_bundle;
  };

  imports = [
    ./modules
  ];
}
