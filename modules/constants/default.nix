{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkOption
    types
    ;

  HOME_DIR_PREFIX = if pkgs.stdenv.hostPlatform.isDarwin then "/Users" else "/local/home";

  CA_BUNDLE =
    if pkgs.stdenv.hostPlatform.isDarwin then
      pkgs.runCommandLocal "export-macos-certs-2022-10-14" { } # Bash
        ''
          # https://stackoverflow.com/questions/40684543/how-to-make-python-use-ca-certificates-from-mac-os-truststore/72053605#72053605
          (
            # Or security find-certificate -a -p ls ...
            /usr/bin/security export -t certs -f pemseq -k /System/Library/Keychains/SystemRootCertificates.keychain
            /usr/bin/security export -t certs -f pemseq -k /Library/Keychains/System.keychain
          ) > $out
        ''
    else
      "/etc/pki/tls/cert.pem";
in
{
  options.realname = mkOption {
    type = types.str;
    default = "Ivan Isakov";
  };

  options.username = mkOption {
    type = types.str;
    default = "ivan";
  };

  options.home_dir_prefix = mkOption {
    type = types.str;
    default = HOME_DIR_PREFIX;
  };

  options.dotfiles_dir = mkOption {
    type = types.str;
    default = "${config.home.homeDirectory}/.dotfiles";
  };

  options.ca_bundle = mkOption {
    type = types.str;
    default = "${CA_BUNDLE}";
  };

  options.mkDotfilesSymlink = mkOption {
    default = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
  };
}
