{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.graphics.enable = mkEnableOption "Enable graphics.";

  config = mkIf config.graphics.enable {
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
      };
      enableRedistributableFirmware = true;
    };
    environment = {
      sessionVariables.NIXOS_OZONE_WL = "1"; # for chromium,electron
      systemPackages = with pkgs; [ pciutils ];
    };
  };

  imports = [
    ./intel.nix
    ./nvidia.nix
  ];
}
