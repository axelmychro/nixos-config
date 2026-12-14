{ config, ... }: {
  imports = [
    ./docker.nix
    ./podman.nix
    ./virtual-machines.nix
  ];
}
