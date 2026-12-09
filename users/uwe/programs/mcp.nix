{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.mcp = {
    enable = true;
    servers = {
      # Shell history search; uses the same package as programs.atuin
      atuin = {
        command = lib.getExe config.programs.atuin.package;
        args = [ "mcp" ];
      };
      nixos = {
        command = lib.getExe pkgs.mcp-nixos;
      };
      # Official remote server, authenticates via OAuth (https://help.raindrop.io/mcp)
      raindrop = {
        url = "https://api.raindrop.io/rest/v2/ai/mcp";
      };
    };
  };
}
