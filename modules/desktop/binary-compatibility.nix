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
  options.desktop.binary_compatibility.enable = mkEnableOption "Binary compatibility.";

  config = mkIf config.desktop.binary_compatibility.enable {
    environment.systemPackages = with pkgs; [
      binutils
      steam-run
    ];
    programs = {
      nix-ld.enable = true;
      fuse = {
        enable = true;
        userAllowOther = true;
      };
      appimage = {
        enable = true;
        # NOTE: This option cures this disease,
        #       """
        #       *: error while loading shared aries:
        #       : cannot open shared object file:
        #       No such file or directory
        #       """
        package = pkgs.appimage-run.override {
          extraPkgs =
            pkgs: with pkgs; [
              webkitgtk_4_1
              libsoup_3
            ];
        };
        binfmt = true;
      };
    };
  };
}
