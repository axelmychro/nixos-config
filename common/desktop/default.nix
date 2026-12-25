{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
in
{
  imports = [
    ## Hardware
    ./audio.nix
    ./bluetooth.nix
    ./power-management.nix
    ./binary-compatibility.nix

    ## Not hardware
    ./display-manager
    ./games.nix
    ./multimedia.nix
    ./sql
  ];
  environment.systemPackages = with pkgs; [
    btop
    fd
    gdu
    ripgrep
    tree
    wget

    ## Archives
    zip
    unzip
    rar
    unrar
    p7zip
  ];
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = mkIf (!config.services.desktopManager.cosmic.enable) pkgs.pinentry-all;
  };
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
}
