{ pkgs, ... }: {
  programs.niri.enable = true;
  # Niri has a screenshot!

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;

  environment.systemPackages = [ pkgs.xwayland-satellite ];
}
