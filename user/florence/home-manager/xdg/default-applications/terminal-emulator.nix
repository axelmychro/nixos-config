{ config, pkgs, ... }:
let
  terminal_emulators = {
    alacritty = {
      command = "alacritty";
      entry = "Alacritty.desktop";
      package = pkgs.alacritty;
    };
    foot = {
      command = "foot";
      entry = "foot.desktop";
      package = pkgs.foot;
    };
    ghostty = {
      command = "ghostty";
      entry = "com.mitchellh.ghostty.desktop";
      package = pkgs.ghostty;
    };
    kitty = {
      command = "kitty";
      entry = "kitty.desktop";
      package = pkgs.kitty;
    };
  };
  default_terminal_emulator =
    terminal_emulators.${config.default_applications.terminal_emulator.program};
in
{
  config = {
    default_applications = {
      terminal_emulator.command = default_terminal_emulator.command;
      terminal_emulator.entry = default_terminal_emulator.entry;
    };
    home.packages = [ default_terminal_emulator.package ];
    programs.kitty.enable = config.default_applications.terminal_emulator.program == "kitty";
  };
}
