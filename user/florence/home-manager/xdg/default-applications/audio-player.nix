{ config, pkgs, ... }:
let
  cfg = config.default_applications.audio_player;
  audio_players = {
    amberol = {
      command = "amberol";
      entry = "io.bassi.Amberol.desktop";
      package = pkgs.amberol;
    };
    elisa = {
      command = "elisa";
      entry = "org.kde.elisa.desktop";
      package = pkgs.elisa;
    };
    rhythmbox = {
      command = "rhythmbox";
      entry = "rhythmbox.desktop";
      package = pkgs.rhythmbox;
    };
  };
  default_audio_player = audio_players.${cfg.program};
in
{
  config = {
    default_applications.audio_player = {
      command = default_audio_player.command;
      entry = default_audio_player.entry;
    };
    home.packages = [ default_audio_player.package ];
    services.amberol.enable = cfg.program == "amberol";
  };
}
