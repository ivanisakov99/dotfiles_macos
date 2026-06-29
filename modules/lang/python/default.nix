{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      pyenv
      python3

      pyright
      isort
      black
      pylint
    ];

    file = {
      ".config/black".source = config.mkDotfilesSymlink "black/black.toml";
      ".config/pylintrc".source = config.mkDotfilesSymlink "pylint/pylintrc.toml";
    };
  };
}
