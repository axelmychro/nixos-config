{ config, pkgs, ... }:
let
  image_viewers = {
    eog = {
      command = "eog";
      entry = "org.gnome.eog.desktop";
      package = pkgs.eog;
    };
    loupe = {
      command = "loupe";
      entry = "org.gnome.Loupe.desktop";
      package = pkgs.loupe;
    };
    ristretto = {
      command = "ristretto";
      entry = "org.xfce.ristretto.desktop";
      package = pkgs.ristretto;
    };
  };
  default_image_viewer = image_viewers.${config.default_applications.image_viewer.program};
in
{
  config = {
    default_applications.image_viewer = {
      inherit (default_image_viewer) command entry;
    };
    home.packages = [ default_image_viewer.package ];
  };
}
