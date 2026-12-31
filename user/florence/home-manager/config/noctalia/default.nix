let
  colour_palettes = import ../../share/colour-palettes.nix;
  colour_palette = "rose_pine_dawn";

  is_rose_pine_colour_palette =
    colour_palette == "rose_pine_vanilla"
    || colour_palette == "rose_pine_moon"
    || colour_palette == "rose_pine_dawn";

  is_dark = colour_palette == "rose_pine_vanilla" || colour_palette == "rose_pine_moon";
  is_light = colour_palette == "rose_pine_dawn";

  dark =
    if colour_palette == "rose_pine_moon" then
      colour_palettes.rose_pine_moon
    else
      colour_palettes.rose_pine_vanilla;
  light = colour_palettes.rose_pine_dawn;
in
{
  xdg.configFile =
    let
      noctalia_config_mode =
        if is_dark then
          "dark"
        else if is_light then
          "light"
        else
          "auto";
      noctalia_config_source = if (colour_palette != null) then "custom" else "builtin";
      noctalia_config_custom_palette = if is_rose_pine_colour_palette then "rose-pine" else "";
    in
    {
      "noctalia/config.toml".text = ''
        # https://docs.noctalia.dev/noctalia/theming/

        [theme]
        mode = "${noctalia_config_mode}"                     # dark | light | auto
        source = "${noctalia_config_source}"                 # builtin | wallpaper | community | custom
        builtin = "Rosé Pine"                                # bundled palette name
        community_palette = ""                               # community palette name when source = "community"
        custom_palette = "${noctalia_config_custom_palette}" # file name (without .json) when source = "custom"
        wallpaper_scheme = ""                                # generator used when source = "wallpaper"

        ${builtins.readFile ./config.toml}
      '';

      "noctalia/palettes/rose-pine.json".text =
        let
          mkTerminal = palette: {
            background = palette.base;
            foreground = palette.text;
            cursor = palette.text;
            cursorText = palette.base;
            selectionBg = palette.highlight_med;
            selectionFg = palette.text;
            normal = {
              black = palette.overlay;
              red = palette.love;
              green = palette.pine;
              yellow = palette.gold;
              blue = palette.foam;
              magenta = palette.iris;
              cyan = palette.rose;
              white = palette.text;
            };
            bright = {
              black = palette.muted;
              red = palette.love;
              green = palette.pine;
              yellow = palette.gold;
              blue = palette.foam;
              magenta = palette.iris;
              cyan = palette.rose;
              white = palette.text;
            };
          };
        in
        builtins.toJSON {
          rose_pine_palette = {
            dark = {
              mPrimary = dark.iris;
              mOnPrimary = dark.base;
              mSecondary = dark.foam;
              mOnSecondary = dark.base;
              mTertiary = dark.pine;
              mOnTertiary = dark.text;
              mError = dark.love;
              mOnError = dark.base;
              mSurface = dark.base;
              mOnSurface = dark.text;
              mSurfaceVariant = dark.surface;
              mOnSurfaceVariant = dark.iris;
              mOutline = dark.muted;
              mShadow = dark.base;
              mHover = dark.overlay;
              mOnHover = dark.text;
              terminal = mkTerminal dark;
            };
            light = {
              mPrimary = light.iris;
              mOnPrimary = light.base;
              mSecondary = light.foam;
              mOnSecondary = light.base;
              mTertiary = light.pine;
              mOnTertiary = light.base;
              mError = light.love;
              mOnError = light.base;
              mSurface = light.base;
              mOnSurface = light.text;
              mSurfaceVariant = light.surface;
              mOnSurfaceVariant = light.text;
              mOutline = light.iris;
              mShadow = light.highlight_med;
              mHover = light.overlay;
              mOnHover = light.text;
              terminal = mkTerminal light;
            };
          };
        };
    };
}
