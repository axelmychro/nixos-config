{
  lib,
  pkgs,
  config,
  ...
}:
{
  imports = [
    ./ai.nix
    ./sql.nix
    ./qt.nix
  ];

  options.common.development.enable = lib.mkEnableOption "Common desktop development options";

  config = lib.mkIf config.common.development.enable {
    programs.tmux.enable = true;
    environment.systemPackages = with pkgs; [
      gcc

      # NOTE: Should be home packages.

      #github-cli
      #zed-editor
      #vscodium
      #python3
      #uv
      #lua
      #nodejs
      #pnpm
      #bun
      #postman
      #swi-prolog
      #k9s
      #just
    ];
  };
}
