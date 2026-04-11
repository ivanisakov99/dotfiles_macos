{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      tmux
    ];

    file = {
      ".tmux.conf".source = mkDotfilesSymlink "tmux/tmux.conf";

      ".local/bin/tmux-sessionizer".source = mkDotfilesSymlink "bin/tmux-sessionizer";
    };
  };
}
