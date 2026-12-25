{ config, nixos_install_version, ... }: {
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    sharedModules = [
      {
        # WARNING: HM is developed against nixos-unstable!
        home.stateVersion = nixos_install_version;
        xdg.portal = {
          enable = config.xdg.portal.enable;
          config = config.xdg.portal.config;
          extraPortals = config.xdg.portal.extraPortals;
        };
      }
      ./qt.nix
      ./shells.nix
      ./vcs.nix
    ];
  };
}
