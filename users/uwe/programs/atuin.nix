{
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    # systemd user service + socket; required for thread capture
    daemon.enable = true;
    settings = {
      # Capture AI coding agent sessions (Claude Code, Codex, ...) as threads
      threads.capture = true;

      # Execute the selected command immediately; press Tab to edit it instead
      enter_accept = true;

      # Don't record commands that contain literal secrets. This complements
      # atuin's built-in secrets_filter, which doesn't cover these patterns.
      # Remove matching entries from existing history with `atuin history prune`.
      history_filter = [
        # export FOO_TOKEN=literal / set -gx FOO_TOKEN literal (not $VAR or (cmd))
        ''(?i)\b(export|set\s+-\w*x\w*)\s+\w*(TOKEN|SECRET|PASSWORD|PASSWD|API_?KEY|PRIVATE_KEY|VERIFICATION_KEY)\w*(=|\s+)['"]?[^\s$'"(]''
        # JSON Web Tokens
        ''eyJ[\w-]{10,}\.eyJ[\w-]{10,}\.''
        # Grafana service account tokens
        ''\bglsa_\w{20,}''
        # Literal bearer tokens in HTTP headers
        ''Bearer\s+[\w.~+/-]{20,}''
      ];
    };
  };

  programs.fish = {
    interactiveShellInit = ''
      bind \cp _atuin_search
      bind -M insert \cp _atuin_search
    '';
  };
}
