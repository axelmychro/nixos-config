{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf optionals;
  cfg = config.graphics.intel;
in
{
  options.graphics.intel = {
    enable = mkEnableOption "Enabled Intel graphics.";
    enable_utils = mkEnableOption "Enable Intel graphics utility.";
  };

  config = mkIf cfg.enable {
    hardware.graphics.extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
      intel-compute-runtime
    ];
    services.xserver.videoDrivers = [ "modesetting" ];

    environment = {
      sessionVariables.LIBVA_DRIVER_NAME = "iHD";
      systemPackages = optionals cfg.enable_utils (
        with pkgs;
        [
          libva-utils
          mesa-demos
        ]
      );
    };
  };
}
