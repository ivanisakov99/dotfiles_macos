{ config, ... }:
{
  home = {
    file = {
      ".ssh/config".source = config.mkDotfilesSymlink "ssh/config";
    };
  };
}
