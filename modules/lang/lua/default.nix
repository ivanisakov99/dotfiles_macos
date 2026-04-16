{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      lua-language-server
      stylua
      luajitPackages.luacheck
      selene
    ];
  };
}
