{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.development.enable {
    services = {
      postgresql = {
        enable = false;
        enableTCPIP = true;
        #port = 5432;
        authentication = pkgs.lib.mkOverride 10 ''
          #type database DBuser origin_address auth_method
          local all      all     trust
          # ... other auth rules ...

          # ipv4
          host  all      all     127.0.0.1/32   trust
          # ipv6
          host  all      all     ::1/128        trust
        '';
        initialScript =
          let
            host_name = config.networking.hostName;
          in
          pkgs.writeText "initial_script" ''
            CREATE ROLE ${host_name} WITH LOGIN PASSWORD '${host_name}' CREATEDB;
            CREATE DATABASE ${host_name};
            GRANT ALL PRIVILEGES ON DATABASE ${host_name} TO ${host_name};
          '';
        # Same thing here, but only db.
        #ensureDatabases = [ host_name ];
      };
      pgadmin = {
        enable = config.services.postgresql.enable;
        #package = pkgs.pgadmin4.overrideAttrs (old: {
        #  NOTE: In case pgAdmin couldn't install properly.
        #  doInstallCheck = false;
        #});
      };
      ollama = {
        enable = config.common.development.ai.localhost.enable;
        package = pkgs.ollama-cuda;
        port = 11434;
      };
      open-webui = {
        enable = config.common.development.ai.localhost.enable;
        environment.WEBUI_AUTH = "False";
        port = 53801;
      };
    };
    programs.tmux.enable = true;
    environment.systemPackages =
      with pkgs;
      [
        #zed-editor
        vscodium # NOTE: Temporary package
        #sqlite
        #rainfrog
        #sqlit-tui
        python3
        lua
        nodejs
        pnpm
        #postman
        #swi-prolog
        #k9s
      ]
      ++ lib.optionals config.common.development.ai.enable [
        # General
        openclaw
        aichat

        # Code
        opencode
        crush
        #claude-code # by Anthropic, requires subscription.
        #codex #by OpenAI, requires phone number.
        #gemini-cli # by Google.

        # Generative
        upscayl
        pixel

      ];
  };
  options.common.development = {
    enable = lib.mkEnableOption "Common desktop development options";
    ai = {
      enable = lib.mkEnableOption "AI in development.";
      localhost.enable = lib.mkEnableOption "Host local LLM with ollama and open-webui.";
    };
  };
}
