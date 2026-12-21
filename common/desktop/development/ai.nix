{
  lib,
  pkgs,
  config,
  ...
}:
{
  options.common.development.ai = {
    enable = lib.mkEnableOption "AI in development.";
    localhost.enable = lib.mkEnableOption "Host local LLM.";
  };
  config = lib.mkIf config.common.development.ai.enable {
    services.ollama = {
      enable = config.common.development.ai.localhost.enable;
      package = pkgs.ollama-cuda;
      port = 11434;
    };
    environment = {
      systemPackages = with pkgs; [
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
  };
}
