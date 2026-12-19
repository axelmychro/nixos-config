{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.games.enable {
    environment.systemPackages = with pkgs; [
      steamcmd

      # Winery
      protonplus
      wineWow64Packages.stable
      winetricks

      # Launcher
      heroic
      osu-lazer-bin
      prismlauncher
    ];
    programs.steam = {
      # NOTE: Millenium has a hash mismatch as of 19-11-2026.

      package = pkgs.steamWithMillennium;
      enable = true;
    };
    programs.gamemode.enable = true;
  };
  options.common.games.enable = lib.mkEnableOption "Common desktop games options.";
}
