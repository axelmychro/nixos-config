{ pkgs, ... }: {
  imports = [
    ./scripts
    ./hardware-configuration.nix
    ./boot.nix
  ];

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

  # WARNING: Should be a temporary option!
  services.cloudflare-warp.enable = false;
}
