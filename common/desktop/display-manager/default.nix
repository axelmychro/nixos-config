{ config, lib, ... }:
let
  cfg = config.common.display_manager;
  gnome_enabled = config.services.desktopManager.gnome.enable;
in
{
  imports = [
    ./sdm.nix
    ./tuigreet.nix
  ];
  options.common.display_manager = lib.mkOption {
    type = lib.types.enum [
      "cosmic-greeter"
      "gdm"
      "sdm"
      "tuigreet"
    ];
    default = if gnome_enabled then "gdm" else "sdm";
    example = "tuigreet";
    description = "Select the system display manager.";
  };
  config = {
    services = {
      greetd.enable = cfg == "tuigreet";
      displayManager = {
        gdm.enable = cfg == "gdm";
        sddm.enable = cfg == "sdm";
        cosmic-greeter.enable = cfg == "cosmic-greeter";
      };
    };
  };
}
