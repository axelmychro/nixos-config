{ lib, config, ... }:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.common.bluetooth.enable = mkEnableOption "Bluetooth.";
  config = mkIf config.common.bluetooth.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
}
