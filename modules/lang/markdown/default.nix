{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      ltex-ls-plus
      markdownlint-cli
      python3Packages.pylatexenc
      marksman
      markdown-toc
    ];

    file = {
      ".config/markdownlint.yaml".source = config.mkDotfilesSymlink "markdownlint/markdownlint.yaml";
      "Library/Application Support/marksman/config.toml".source =
        config.mkDotfilesSymlink "marksman/config.toml";
    };
  };
}
