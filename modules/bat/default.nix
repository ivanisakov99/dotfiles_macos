{ ... }:
{
  programs.bat = {
    enable = true;

    config = {
      map-syntax = [
        "zshrc:Bourne Again Shell (bash)"
        "zshenv:Bourne Again Shell (bash)"
        "Brewfile:Bourne Again Shell (bash)"
      ];
    };
  };
}
