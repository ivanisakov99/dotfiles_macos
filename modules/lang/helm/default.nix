{ pkgs, ... }:
let
  # NOTE: Doesn't yet exist in nixpkgs.
  helmfmt = pkgs.stdenv.mkDerivation rec {
    pname = "helmfmt";
    version = "0.5.0";

    src = pkgs.fetchurl {
      url = "https://github.com/digitalstudium/helmfmt/releases/download/v${version}/helmfmt_Darwin_arm64.tar.gz";
      hash = "sha256-fBRfT1eZrT7i6D3I29hO8AdaB/6r/My43hXvnSN6gxI=";
    };

    sourceRoot = ".";

    installPhase = # Bash
      ''
        ls -la
        install -Dm755 helmfmt $out/bin/helmfmt
      '';

    vendorHash = "sha256-fBRfT1eZrT7i6D3I29hO8AdaB/6r/My43hXvnSN6gxI=";
  };
in
{
  home = {
    packages = with pkgs; [
      helm-ls
      helmfmt
    ];
  };
}
