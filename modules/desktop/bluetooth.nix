{ lib, config, ... }:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.desktop.bluetooth.enable = mkEnableOption "Bluetooth.";

  config = mkIf config.desktop.bluetooth.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
}
