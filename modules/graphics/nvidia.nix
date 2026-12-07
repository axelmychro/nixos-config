{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.graphics.nvidia = {
    enable = lib.mkEnableOption "Enable Nvidia graphics.";
    enable_cuda = lib.mkEnableOption "Enable CUDA for Nvidia.";
  };

  config = lib.mkIf config.modules.graphics.nvidia.enable {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      open = true;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true; # nvidia-offload %command%
        };

        intelBusId = lib.mkIf config.modules.graphics.intel.enable "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";

        sync.enable = false; # WARNING: only enable if you hate your laptop.
        reverseSync.enable = false; # WARNING: Please NEVER enable for a laptop.
      };
      powerManagement = {
        enable = true;
        finegrained = true;
      };
      modesetting.enable = true;
    };
    environment.systemPackages = with pkgs; [
      nvtopPackages.nvidia
      vulkan-tools
    ];

    # WARNING: This option WILL cause all programs with cuda support to compile from source IF binary caches are not set.
    nixpkgs.config.cudaSupport = config.modules.graphics.nvidia.enable_cuda;
  };
}
