{ inputs, ... }:
let
  # NOTE: Hardcoded theme variable.
  theme = "rose-pine";
in
if (inputs ? nixvim) then
  {
    imports = [
      inputs.nixvim.homeModules.default
      ./config
      ./plugins
      ./lang/index.nix
    ];
    programs.nixvim = {
      enable = true;

      colorschemes = {
        rose-pine = {
          enable = true;
          settings.variant =
            if theme == "rose-pine" then
              "main"
            else if theme == "rose-pine-dawn" then
              "dawn"
            else
              "";
        };
      };
      colorscheme = if ((theme == "rose-pine") || (theme == "rose-pine-dawn")) then "rose-pine" else "";
      globals.mapleader = " ";
      clipboard = {
        register = "unnamedplus";
        providers.wl-copy.enable = true;
      };
    };
  }
else
  { }
