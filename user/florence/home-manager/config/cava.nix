{ config, ... }:
let
  colours_palettes = import ../share/colour-palettes.nix;
  colour_palette = "rose_pine_dawn";

  selected_colour_palette =
    let
      quote = hex: "'${hex}'";
      colours = colours_palettes.${colour_palette} or null;
    in
    if colours != null then
      {
        background = quote colours.base;
        gradient = 1;
        gradient_count = 6;
        gradient_color_1 = quote colours.pine;
        gradient_color_2 = quote colours.foam;
        gradient_color_3 = quote colours.iris;
        gradient_color_4 = quote colours.love;
        gradient_color_5 = quote colours.rose;
        gradient_color_6 = quote colours.gold;
      }
    else
      null;
in
{
  programs.cava = {
    enable = true;
    settings =
      if (!config.stylix.targets.cava.enable && selected_colour_palette != null) then
        { color = selected_colour_palette; }
      else
        { };
  };
}
