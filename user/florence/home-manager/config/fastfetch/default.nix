{ inputs, ... }: {
  programs = {
    fastfetch.enable = true;
    hyfetch.enable = true;
  };
  xdg.configFile = {
    "fastfetch/config.jsonc".source = ./config.jsonc;
    "fastfetch/cconf.json".source = ./cconf.json;
    "fastfetch/closure.png".source = "${inputs.assets}/icons/closure.png";
  };
}
