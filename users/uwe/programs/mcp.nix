{
  config,
  pkgs,
  lib,
  ...
}:
let
  # github-mcp-server authenticated with the token from `gh auth login` (OAuth),
  # so no secret ends up in the Nix store.
  githubMcp = pkgs.writeShellScript "github-mcp-server" ''
    if ! token=$(${lib.getExe config.programs.gh.package} auth token 2>/dev/null); then
      echo "github-mcp-server: not logged in to GitHub, run 'gh auth login'" >&2
      exit 1
    fi
    export GITHUB_PERSONAL_ACCESS_TOKEN="$token"
    exec ${lib.getExe pkgs.github-mcp-server} stdio --toolsets=default,stargazers
  '';
in
{
  programs.mcp = {
    enable = true;
    servers = {
      # Shell history search; uses the same package as programs.atuin
      atuin = {
        command = lib.getExe config.programs.atuin.package;
        args = [ "mcp" ];
      };
      github = {
        command = toString githubMcp;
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
