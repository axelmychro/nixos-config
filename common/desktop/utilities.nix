{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.utilities.enable {
    environment.systemPackages = with pkgs; [
      mpvpaper
      wvkbd
      calcurse
      gnome-clocks
      age
      peazip
      ente-auth
      #bitwarden-desktop
      pandoc
      jq
      pup

      # text editor
      mousepad

      # file manager
      #cosmic-files

      # system information
      gparted
      dmidecode

      # clipboaard manager
      wl-clipboard # useful "... | wl-copy" pipe
      cliphist

      ## Forensic
      file
      exiftool
      steghide
      stegseek
      zsteg
      sherlock
      maigret
    ];
    programs.gnupg.agent = {
      enable = true;
      pinentryPackage = pkgs.pinentry-all;
    };
  };
  options.common.utilities.enable = lib.mkEnableOption "Common desktop utility packages.";
}
