{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.internet.enable {
    environment.systemPackages = with pkgs; [
      # Browser
      #firefox
      librewolf
      tor-browser

      # Clients
      qbittorrent
      proton-vpn
      localsend
    ];
    programs.thunderbird.enable = false;
  };
  options.common.internet.enable = lib.mkEnableOption "Common desktop internet packages.";
}
