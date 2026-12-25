{ config, pkgs, ... }:
let
  video_players = {
    haruna = {
      command = "haruna";
      entry = "org.kde.haruna.desktop";
      package = pkgs.haruna;
    };
    mpv = {
      command = "mpv";
      entry = "mpv.desktop";
      package = pkgs.mpv;
    };
    vlc = {
      command = "vlc";
      entry = "vlc.desktop";
      package = pkgs.vlc;
    };
  };
  default_video_player = video_players.${config.default_applications.video_player.program};
in
{
  config = {
    default_applications = {
      video_player = {
        inherit (default_video_player) command entry;
      };
    };
    home.packages = [ default_video_player.package ];
  };
}
