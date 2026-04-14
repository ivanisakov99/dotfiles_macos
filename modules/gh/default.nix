{ pkgs, lib, ... }:
let
  inherit (lib)
    hm
    ;

  authScript = pkgs.writeShellApplication {
    name = "gh-auth";
    runtimeEnv = {
      PATH = lib.concatStringsSep ":" [
        "/usr/bin"
      ];
    };
    text = # Bash
      ''
        if ! ${pkgs.gh}/bin/gh auth status &>/dev/null; then
            echo "Setting up GitHub CLI..."
            ${pkgs.gh}/bin/gh auth login \
                --git-protocol "ssh" \
                --hostname github.com \
                --web \
                --skip-ssh-key

            ${pkgs.gh}/bin/gh config set git_protocol ssh
        else
            echo "GitHub CLI is setup"
        fi
      '';
  };
in
{
  home = {
    packages = with pkgs; [
      gh
    ];

    activation = {
      ghAuth =
        hm.dag.entryAfter [ "installPackages" ] # Bash
          ''
            ${authScript}/bin/gh-auth
          '';
    };
  };
}
