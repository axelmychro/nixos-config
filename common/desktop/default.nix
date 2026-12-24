{ lib, ... }:
let
  inherit (lib) mkDefault;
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
    ./development
    ./games.nix
    ./graphics.nix
    ./gstreamer.nix
    ./internet.nix
    ./multimedia.nix
    ./office.nix
    ./terminal.nix
    ./utilities.nix
  ];
  common = {
    development = {
      enable = mkDefault true;
      ai = {
        enable = mkDefault true;
        localhost.enable = mkDefault false;
      };
      sql = {
        enable = mkDefault true;
        postgres.enable = mkDefault false;
      };
      qt.enable = mkDefault false;
    };
  };
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
}
