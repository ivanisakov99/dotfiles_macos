{ lib, config, ... }:
{
  home = {
    activation = {
      createObsidianLink =
        lib.hm.dag.entryAfter [ "installPackages" ] # Bash
          ''
            if [ ! -e "${config.home.homeDirectory}/Obsidian" ]; then
                ln -sv "${config.home.homeDirectory}/Library/Mobile Documents/iCloud~md~obsidian/Documents" \
                    "${config.home.homeDirectory}/Obsidian"
            fi
          '';
    };
  };
}
