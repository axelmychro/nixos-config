{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (lib)
    mkDefault
    mkIf
    mkMerge
    mkOption
    ;
  inherit (lib.types) enum;
in
{
  imports = [ inputs.silentSDDM.nixosModules.default ];
  options.common.display_manager = mkOption {
    type = enum [
      "cosmic-greeter"
      "gdm"
      "sdm"
    ];
    default = "sdm";
    example = "sdm";
    description = "Select the system display manager.";
  };
  config =
    let
      cfg = config.common.display_manager;
      gnomeEnabled = config.services.desktopManager.gnome.enable;
      cosmicEnabled = config.services.desktopManager.cosmic.enable;
    in
    mkMerge [
      (mkIf gnomeEnabled { common.display_manager = mkDefault "gdm"; })
      (mkIf (cosmicEnabled && !gnomeEnabled) { common.display_manager = mkDefault "cosmic-greeter"; })
      (mkIf (cfg == "cosmic-greeter") { services.displayManager.cosmic-greeter.enable = true; })
      (mkIf (cfg == "gdm") { services.displayManager.gdm.enable = true; })
      (mkIf (cfg == "sdm") {
        services.displayManager.sddm = {
          enable = true;
          wayland.enable = true;
        };
        programs.silentSDDM.enable = true;
      })
    ];
}
