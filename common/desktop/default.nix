{ lib, pkgs, ... }:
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
    ./gstreamer.nix
    ./internet.nix
    ./multimedia.nix
    ./office.nix
  ];
  common = {
    development = {
      enable = mkDefault true;
      ai = {
        enable = mkDefault true;
        localhost.enable = mkDefault false;
      };
      qt.enable = mkDefault false;
    };
  };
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
    pinentryPackage = pkgs.pinentry-all;
  };
  xdg.portal = {
    enable = true;
    wlr.enable = true;
  };
}
