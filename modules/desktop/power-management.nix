{ lib, config, ... }:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.desktop.power_management.enable = mkEnableOption "Power management.";

  config = mkIf config.desktop.power_management.enable {
    services = {
      thermald.enable = true;
      upower = {
        enable = true;
        percentageLow = 50;
        percentageCritical = 20;
        ignoreLid = true;
      };
      # WARN: The options power-profiles-daemon, tlp, and auto-cpufreq conflict
      #       if at least two are enabled together.
      power-profiles-daemon.enable = true;
    };
  };
}
