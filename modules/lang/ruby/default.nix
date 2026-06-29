{ pkgs, config, ... }:
{
  home = {
    packages = with pkgs; [
      rbenv
      ruby

      solargraph
      rubocop
    ];

    file = {
      ".config/solargraph/config.yml".source = config.mkDotfilesSymlink "solargraph/config.yml";
      ".config/rubocop/config.yml".source = config.mkDotfilesSymlink "rubocop/config.yml";
    };
  };
}
