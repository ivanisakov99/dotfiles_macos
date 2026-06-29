{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      opencode
    ];

    file = {
      ".config/opencode/opencode.json".source = config.mkDotfilesSymlink "opencode/opencode.json";
    };
  };
}
