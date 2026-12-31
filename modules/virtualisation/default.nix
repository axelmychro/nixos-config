{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./docker.nix
    ./podman.nix
    ./virtual-machines.nix
  ];

  config = lib.mkIf (config.modules.docker.enable || config.modules.podman.enable) {
    environment.systemPackages = with pkgs; [
      dive
    ];
  };
}
