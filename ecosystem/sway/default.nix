{ pkgs, ... }: {
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
  services.gnome.gnome-keyring.enable = true;

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    swaylock.enableGnomeKeyring = true;
  };
  environment = {
    sessionVariables.SWAY_UNSUPPORTED_GPU = "true";
    systemPackages = with pkgs; [
      swaynotificationcenter

      # Screenshot
      grim
      slurp
      sway-contrib.grimshot
    ];
  };
}
