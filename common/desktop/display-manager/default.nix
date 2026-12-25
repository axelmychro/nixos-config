{ config, lib, ... }:
let
  inherit (lib) mkOption;
  inherit (lib.types) enum;
  cfg = config.common.display_manager;
  gnome_enabled = config.services.desktopManager.gnome.enable;
  cosmic_enabled = config.services.desktopManager.cosmic.enable;
in
{
  imports = [ ./sdm.nix ];
  options.common.display_manager = mkOption {
    type = enum [
      "cosmic-greeter"
      "gdm"
      "sdm"
    ];
    default =
      if gnome_enabled then
        "gdm"
      else if cosmic_enabled then
        "cosmic-greeter"
      else
        "sdm";
    example = "sdm";
    description = "Select the system display manager.";
  };
  config.services.displayManager =
    if gnome_enabled then
      { gdm.enable = true; }
    else if (cosmic_enabled && cfg != "sdm") then
      { cosmic-greeter.enable = true; }
    else
      { sddm.enable = true; };
}
