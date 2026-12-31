{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf optionals;
  cfg = config.graphics.nvidia;
in
{
  options.graphics.nvidia = {
    enable = mkEnableOption "Enable Nvidia graphics.";
    enable_cuda = mkEnableOption "Enable CUDA for Nvidia.";
    enable_utils = mkEnableOption "Enable Nvidia graphics utility.";
  };

  config = mkIf cfg.enable {
    services.xserver.videoDrivers = [
      "modesetting"
      "nvidia"
    ];
    hardware.nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      open = true;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true; # nvidia-offload %command%
        };

        intelBusId = "PCI:0@0:2:0";
        nvidiaBusId = "PCI:1@0:0:0";

        sync.enable = false; # WARNING: only enable if you hate your laptop.
        reverseSync.enable = false; # WARNING: Please NEVER enable for a laptop.
      };
      powerManagement = {
        enable = true;
        finegrained = true;
      };
      modesetting.enable = true;
    };
    environment.systemPackages = [
      pkgs.nvtopPackages.nvidia
    ]
    ++ optionals cfg.enable_utils [ pkgs.vulkan-tools ];

    # WARNING: This option WILL cause all programs with cuda support to compile from source IF binary caches are not set.
    nixpkgs.config.cudaSupport = cfg.enable_cuda;
  };
}
