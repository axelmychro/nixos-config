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

      ## Winery
      protonplus
      wineWow64Packages.stable # support both 32- and 64-bit applications
      winetricks
    ];
    programs = {
      steam = {
        enable = true;
        package = pkgs.steamWithMillennium;
      };
      gamemode.enable = true;
    };
  };
  options.common.games.enable = lib.mkEnableOption "Wine, Proton, Steam.";
}
