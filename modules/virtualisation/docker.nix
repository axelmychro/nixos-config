{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.modules.docker.enable = lib.mkEnableOption "Enable Docker.";

  config = lib.mkIf config.modules.docker.enable {
    virtualisation = {
      containers.enable = config.virtualisation.docker.enable;
      docker = {

        enable = true;
        # NOTE: If you use the btrfs filesystem,
        #       you might need to set the storageDriver option:
        storageDriver = lib.mkIf (config.fileSystems."/".fsType == "btrfs") "btrfs";
      };
    };
    # WARNING: This option has a lot of consequences.
    # hardware.nvidia-container-toolkit.enable = config.modules.graphics.nvidia.enable;
    environment.systemPackages = with pkgs; [
      docker-compose
      lazydocker
    ];
  };
}
