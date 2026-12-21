{
  lib,
  pkgs,
  config,
  ...
}:
{
  options.common.development = {
    enable = lib.mkEnableOption "Common desktop development options";
    qt.enable = lib.mkEnableOption "Development environment with Qt Creator";
    ai = {
      enable = lib.mkEnableOption "AI in development.";
      localhost.enable = lib.mkEnableOption "Host local LLM.";
    };
  };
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
    };
    programs.tmux.enable = true;
    environment = {
      #sessionVariables.QT_PLUGIN_PATH = "${pkgs.qt6.qtbase}/lib/qt-6/plugins";
      systemPackages =
        with pkgs;
        [
          gcc
          github-cli
          #zed-editor
          vscodium # NOTE: Temporary package
          #sqlite
          #rainfrog
          #sqlit-tui
          python3
          uv
          lua
          nodejs
          bun
          pnpm
          #postman
          #swi-prolog
          #k9s
          just
        ]
        ++ lib.optionals config.common.development.qt.enable [
          qt6.qtbase
          qt6.qttools
          qt6.qtdeclarative
          qt6.qt5compat
          qt6.qtwebengine # This contains the WebEngineWidgets config
          cmake
          gnumake
          gdb
          qtcreator
        ]
        ++ lib.optionals config.common.development.ai.enable [
          # General
          #openclaw
          aichat

          # Code
          opencode
          crush
          #claude-code # by Anthropic, requires subscription.
          #codex #by OpenAI, requires subscription.
          antigravity-ide
          antigravity-cli

          # Generative
          # BUG: I'd rather open upscayl through the terminal.
          upscayl
          video2x
        ];
    };
  };
}
