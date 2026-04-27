{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      vscode-json-languageserver
      jq-lsp
    ];
  };
}
