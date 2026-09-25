{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      ltex-ls-plus
      markdownlint-cli
      python3Packages.pylatexenc
      marksman
    ];

    file = {
      ".config/markdownlint.yaml".source = config.mkDotfilesSymlink "markdownlint/markdownlint.yaml";
    };
  };
}
