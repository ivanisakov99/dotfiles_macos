{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      rbenv
      ruby

      solargraph
      rubocop
    ];

    file = {
      ".config/solargraph/config.yml".source = mkDotfilesSymlink "solargraph/config.yml";
      ".config/rubocop/config.yml".source = mkDotfilesSymlink "rubocop/config.yml";
    };
  };
}
