{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.graphics.intel = {
    enable = lib.mkEnableOption "Enable base support.";
    utilities.enable = lib.mkEnableOption "Enable VMware host.";
  };

  config = lib.mkIf config.modules.graphics.intel.enable {
    hardware.graphics.extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
      intel-compute-runtime
    ];
    services.xserver.videoDrivers = [
      "modesetting"
    ];
    environment = {
      sessionVariables.LIBVA_DRIVER_NAME = "iHD";
      systemPackages = with pkgs; [
        libva-utils
        mesa-demos
      ];
    };
  };
}
