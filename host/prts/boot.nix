{ inputs, ... }: {
  imports = [ inputs.akgrub.nixosModules.akgrub ];

  boot.loader = {
    efi.canTouchEfiVariables = true;

    akgrub = {
      enable = true;
      theme = "priestess";
    };
    grub = {
      efiSupport = true;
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
}
