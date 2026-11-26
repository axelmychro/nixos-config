{ config, lib, ... }: {

  config = lib.mkIf config.modules.docker.enable {
    virtualisation.docker.enable = true;
    # NOTE: If you use the btrfs filesystem, you might need to set the storageDriver option:
    virtualisation.docker.storageDriver =
      if (config.fileSystems."/".fsType == "btrfs") then "btrfs" else null;

  };
  options.modules.docker.enable = lib.mkEnableOption "Enable the Docker module.";
}
