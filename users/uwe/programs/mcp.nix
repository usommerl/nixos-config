{ pkgs, lib, ... }:
{
  programs.mcp = {
    enable = true;
    servers = {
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
