{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.modules.podman.enable {
    # Enable common container config files in /etc/containers
    virtualisation = {
      podman = {
        enable = true;
        # Create a `docker` alias for podman, to use it as a drop-in replacement
        dockerCompat = !config.virtualisation.docker.enable;
        # Required for containers under podman-compose to be able to talk to each other.
        defaultNetwork.settings.dns_enabled = true;
      };
    };
    environment.systemPackages = with pkgs; [
      dive # look into docker image layers
      podman-tui # status of containers in the terminal
      docker-compose # start group of containers for dev
      podman-compose # start group of containers for dev
    ];
  };
  options.modules.podman.enable = lib.mkEnableOption "Enable the Podman module.";
}
