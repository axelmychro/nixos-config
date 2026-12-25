{ nixos_install_version, pkgs, ... }: {
  imports = [
    ./scripts
    ./hardware-configuration.nix
    ./boot.nix
  ];
  system.stateVersion = nixos_install_version;
  networking.hostName = "prts";
  time.timeZone = "Asia/Bangkok";
  i18n.defaultLocale = "en_AU.UTF-8";

  nix.settings = {
    trusted-users = [ "@wheel" ];
    cores = 8;
    max-jobs = 2;
  };
  services.fwupd.enable = true; # firmware update daemon
  zramSwap.enable = true; # 50% by default

  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      nerd-fonts.go-mono
      corefonts
    ];
  };
}
