{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  imports = [ ./localhost.nix ];
  options.common.development.ai.enable = mkEnableOption "AI in development.";
  config = mkIf config.common.development.ai.enable {
    environment.systemPackages = with pkgs; [
      ## General
      aichat

      ## Code

      ### Agnostic
      opencode
      crush

      ###  Anthropic Claude
      claude-code

      ### OpenAI
      codex

      ## Google Gemini
      antigravity-ide
      antigravity-cli

      ## Generative
      # BUG: I'd rather open upscayl through the terminal.
      upscayl
      video2x
    ];
  };
}
