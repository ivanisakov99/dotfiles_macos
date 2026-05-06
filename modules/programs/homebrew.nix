{
  pkgs,
  config,
  lib,
  ...
}:
let
  inherit (lib)
    mkEnableOption
    mkOption
    mkIf
    hm
    types
    ;

  cfg = config.programs.homebrew;

  dotfilesDir = "${config.dotfiles_dir}";
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/${file}";

  brewPrefix = if pkgs.stdenv.hostPlatform.isAarch64 then "/opt/homebrew" else "/usr/local";

  installScript = pkgs.writeShellApplication {
    name = "install-homebrew";

    runtimeInputs = with pkgs; [
      coreutils-full
      git
      curl
    ];

    text = # Bash
      ''
        export NONINTERACTIVE=1
        bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      '';
  };

  brewBundleScript = pkgs.writeShellApplication {
    name = "brew-bundle";

    runtimeEnv = {
      PATH = "${brewPrefix}/bin";
    };

    # TODO: Keep an eye out for a different `--no-quarantine` solution.
    #  Currently, you can't do `brew bundle --no-quarantine` as an option.
    #  It's currently exported in zshrc:
    #  export HOMEBREW_CASK_OPTS="--no-quarantine"
    #  https://github.com/Homebrew/homebrew-bundle/issues/474
    text = # Bash
      ''
        export HOMEBREW_CASK_OPTS="--no-quarantine"
        ${brewPrefix}/bin/brew bundle --verbose --global
        unset HOMEBREW_CASK_OPTS
      '';
  };

  brewDoctorScript = pkgs.writeShellApplication {
    name = "brew-doctor";

    runtimeEnv = {
      PATH = "${brewPrefix}/bin";
    };

    text = # Bash
      ''
        set +e
        ${brewPrefix}/bin/brew doctor
        set -e
      '';
  };
in
{
  options = {
    programs.homebrew = {
      enable = mkEnableOption "Homebrew";

      brewPrefix = mkOption {
        type = types.str;
        default = brewPrefix;
        description = "Homebrew prefix";
      };
    };
  };

  config = mkIf cfg.enable {
    home = {
      file.".Brewfile".source = mkDotfilesSymlink "Brewfile";

      activation = {
        installHomebrew =
          hm.dag.entryAfter [ "installPackages" ] # Bash
            ''
              if ! [ -e ${brewPrefix}/bin/brew ]
              then
                ${installScript}/bin/install-homebrew

                echo "Setting up completions..."
                rm -f $HOME/.zcompdump
                chmod -R go-w "${brewPrefix}/share"
                chmod -R go-w "${brewPrefix}/share/zsh"
              else
                echo "Homebrew installed"
              fi
            '';

        # TODO: Maybe introduce `brew update` & `brew upgrade`, if brew and packages don't update regularly
        brewBundle =
          hm.dag.entryAfter [ "installHomebrew" ] # Bash
            ''
              if ! [ -d $HOME/.envimprovement ] || ! [ -e $HOME/.envimprovement/brewBundle ]
              then
                mkdir -pv $HOME/.envimprovement
                echo "this file's timestamp is used for brew bundle installation/update" > $HOME/.envimprovement/brewBundle
                touch -d "-2 hours" $HOME/.envimprovement/brewBundle
              fi

              if touch $HOME/.envimprovement/brewBundle-now 2>/dev/null \
                && [ $HOME/.envimprovement/brewBundle-now -nt $HOME/.envimprovement/brewBundle ]
              then
                echo "Installing brew packages..."
                ${brewBundleScript}/bin/brew-bundle

                touch -d "+24 hours" $HOME/.envimprovement/brewBundle
              else
                echo "Skipping Brew bundle"
              fi
            '';

        brewDoctor =
          hm.dag.entryAfter [ "brewBundle" ] # Bash
            ''
              ${brewDoctorScript}/bin/brew-doctor
            '';
      };
    };
  };
}
