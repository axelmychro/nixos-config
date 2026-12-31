{
  inputs,
  nixos_install_version,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    inputs.akgrub.nixosModules.akgrub
    ./scripts
  ];

  system.stateVersion = nixos_install_version;
  boot = {
    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto;

    loader = {
      akgrub = {
        enable = true;
        theme = "priestess";
      };
      grub = {
        device = "nodev";
        configurationLimit = 2;
        useOSProber = false;

        extraEntries =
          let
            gentooPartition = "e04ea3ec-7f23-4caa-bee1-1b0ebc3247b0";
          in
          ''
            menuentry 'Gentoo' --class gentoo --class gnu-linux --class gnu --class os {
              insmod part_gpt
              insmod ext2
              search --no-floppy --fs-uuid --set=root ${gentooPartition}
              linux /boot/vmlinuz root=UUID=${gentooPartition} quiet
              initrd /boot/initramfs.img
            }
          '';
      };
    };
  };
  networking.hostName = "prts";
  time.timeZone = "Asia/Bangkok";
  i18n.defaultLocale = "en_AU.UTF-8";

  nix.settings = {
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
