{
  config,
  lib,
  osConfig,
  ...
}:
let
  hyprland_cfg = osConfig.programs.hyprland;

  colour_palettes = import ../../share/colour-palettes.nix;
  colour_palette = "rose_pine_dawn";

in
{
  services.hyprpolkitagent.enable = hyprland_cfg.enable;

  wayland.windowManager.hyprland = {
    inherit (hyprland_cfg) enable;

    # WARNING: If you use the Home Manager module, make sure to disable the systemd integration as it conflicts with UWSM.
    systemd.enable = !hyprland_cfg.withUWSM;

    configType = "lua";
    extraConfig =
      let
        colours = colour_palettes.${colour_palette};
        strip = lib.removePrefix "#";

        current_theme = {
          base = strip colours.base;
          muted = strip colours.muted;
          primary = strip colours.iris;
          secondary = strip colours.love;
          tertiary = strip colours.foam;
        };
      in
      ''
        local theme <const> = {
        	base = "${current_theme.base}",
        	muted = "${current_theme.muted}",
        	primary = "${current_theme.primary}",
        	secondary = "${current_theme.secondary}",
        	tertiary = "${current_theme.tertiary}",
        }
        local default_applications <const> = {
          terminal_emulator = "${config.default_applications.terminal_emulator.command}",
          file_manager = "${config.default_applications.file_manager.command}",
          web_browser = "${config.default_applications.web_browser.command}",
        }
        ${builtins.readFile ./hyprland.lua}
      '';
  };
}
