{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      tmux
    ];

    file = {
      ".tmux.conf".source = config.mkDotfilesSymlink "tmux/tmux.conf";

      ".local/bin/tmux-sessionizer".source = config.mkDotfilesSymlink "bin/tmux-sessionizer";
    };
  };
}
