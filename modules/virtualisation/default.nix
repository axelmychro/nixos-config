{ config, ... }: {
  virtualisation.containers.enable =
    config.virtualisation.docker.enable || config.virtualisation.podman.enable;

  imports = [
    ./docker.nix
    ./podman.nix
    ./virtual-machines.nix
  ];
}
