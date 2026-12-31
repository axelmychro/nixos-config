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
  options.desktop.games.enable = mkEnableOption "Wine, Proton, Steam.";

  config = mkIf config.desktop.games.enable {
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
}
