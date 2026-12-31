{ lib, pkgs, ... }:
let
  inherit (lib) mkForce;
in
{
  services = {
    desktopManager.plasma6.enable = true;
    displayManager.defaultSession = mkForce "plasma";
  };

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    ark
    #dolphin
    elisa
    gwenview
    kate
    konsole
    okular
    plasma-browser-integration
  ];
}
