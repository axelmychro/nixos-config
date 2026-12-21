{ lib, assets, ... }:
{
  boot.loader =
    let
      config_max = 2;
    in
    {
      efi.canTouchEfiVariables = true;

      systemd-boot = {
        enable = lib.mkForce false;
        configurationLimit = config_max;
        consoleMode = "0";
      };
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        configurationLimit = config_max;
        useOSProber = false;

        gfxmodeEfi = "1920x1080";
        gfxpayloadEfi = "keep";
        gfxmodeBios = "1920x1080";
        gfxpayloadBios = "keep";

        font = "${assets}/GoMonoNerdFont-Regular.ttf";
        fontSize = 24;

        backgroundColor = "#ffffff";
        theme = "${assets}/grub/theme";
        splashImage = "${assets}/grub/splash.png";
        splashMode = "normal";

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
