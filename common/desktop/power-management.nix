{ lib, config, ... }: {
  config = lib.mkIf config.common.power_management.enable {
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
  options.common.power_management.enable = lib.mkEnableOption "Power management.";
}
