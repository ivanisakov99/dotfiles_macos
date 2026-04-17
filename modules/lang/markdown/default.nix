{ pkgs, config, ... }:
let
  mkDotfilesSymlink = file: config.lib.file.mkOutOfStoreSymlink "${config.dotfiles_dir}/${file}";
in
{
  home = {
    packages = with pkgs; [
      ltex-ls-plus
      markdownlint-cli
      python3Packages.pylatexenc
    ];

    file = {
      ".config/markdownlint.yaml".source = mkDotfilesSymlink "markdownlint/markdownlint.yaml";
    };
  };
}
