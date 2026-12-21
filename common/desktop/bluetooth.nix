{ lib, config, ... }: {
  options.common.bluetooth.enable = lib.mkEnableOption "Bluetooth.";

  config = lib.mkIf config.common.bluetooth.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
}
