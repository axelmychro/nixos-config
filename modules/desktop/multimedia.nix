{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.desktop.multimedia.enable = mkEnableOption "Common desktop multimedia options.";

  config = mkIf config.desktop.multimedia.enable {
    environment.systemPackages = with pkgs; [
      ffmpeg
      ffmpegthumbnailer
    ];
    programs.obs-studio = {
      enable = true;
      enableVirtualCamera = true;
      package = pkgs.obs-studio.override { cudaSupport = true; };
    };
    services.tumbler.enable = true;
  };
}
