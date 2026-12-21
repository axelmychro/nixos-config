{ lib, config, ... }: {
  config = lib.mkIf config.common.bluetooth.enable {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };
  };
  options.common.bluetooth.enable = lib.mkEnableOption "Bluetooth.";
}
