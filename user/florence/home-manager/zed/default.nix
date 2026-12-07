{
  config,
  lib,
  #theme,
  ...
}:
let
  # NOTE: Hardcoded this because I want dark theme.
  theme = "rose-pine";
  font_name = "GoMono Nerd Font";
  rose_pine_theme =
    if (theme == "rose-pine-dawn") then
      "Rosé Pine Dawn"
    else if (theme == "rose-pine-moon") then
      "Rosé Pine Moon"
    else if (theme == "rose-pine") then
      "Rosé Pine"
    else
      "";
in
{
  imports = [
    ./lang
  ];

  programs.zed-editor = lib.mkMerge [
    {
      enable = true;

      extensions = [
        "editorconfig"
        "git-firefly"
        "colored-zed-icons-theme"
        "astro"
      ];

      userSettings = {
        vim_mode = true;
        disable_ai = true;
        telemetry = {
          diagnostics = false;
          metrics = false;
        };

        format_on_save = "on";
        redact_private_values = true;
        show_whitespaces = "all";
        toolbar.breadcrumbs = true;
        use_system_path_prompts = false;
        use_system_prompts = false;

        icon_theme = "Colored Zed Icons Theme Dark";
      };
    }

    (lib.mkIf (!config.stylix.targets.zed.enable) {
      extensions = lib.optionals (rose_pine_theme != "") [ "rose-pine-theme" ];

      userSettings = {
        buffer_font_family = font_name;
        terminal.font_family = font_name;
        ui_font_family = font_name;

        theme = rose_pine_theme;
        # OR
        #lib.mkIf rose_pine_theme {
        #dark = "Rosé Pine";
        #light = "Rosé Pine Dawn";
        #};
      };
    })
  ];
}
