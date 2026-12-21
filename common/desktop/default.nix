{
  imports = [
    ## Hardware
    ./audio.nix
    ./bluetooth.nix
    ./power-management.nix
    ./binary-compatibility.nix

    ## Not hardware
    ./display-manager.nix
    ./development.nix
    ./games.nix
    ./graphics.nix
    ./gstreamer.nix
    ./internet.nix
    ./multimedia.nix
    ./office.nix
    ./terminal.nix
    ./utilities.nix
  ];
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    config = {
      common.default = [
        "gtk"
      ];
      cosmic = {
        default = [
          "cosmic"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "gnome-keyring"
        ];
      };
      kde = {
        default = [
          "kde"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "kwallet"
        ];
      };
      gnome = {
        default = [
          "gnome"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "gnome-keyring"
        ];
      };
      hyprland = {
        default = [
          "hyprland"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "gnome-keyring"
        ];
      };
      sway = {
        default = [
          "gtk"
        ];
        "org.freedesktop.impl.portal.Screenshot" = [
          "wlr"
        ];
        "org.freedesktop.impl.portal.ScreenCast" = [
          "wlr"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "gnome-keyring"
        ];
      };
      pantheon = {
        default = [
          "pantheon"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Secret" = [
          "gnome-keyring"
        ];
      };
      x-cinnamon = {
        default = [
          "xapp"
          "gtk"
        ];
      };
    };
  };
}
