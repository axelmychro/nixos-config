{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.binaryCompatibility.enable {
    environment = {
      sessionVariables.LD_LIBRARY_PATH = "$NIX_LD_LIBRARY_PATH";
      systemPackages = with pkgs; [
        binutils
        steam-run
      ];
    };
    programs = {
      nix-ld = {
        enable = true;
        libraries = [ pkgs.stdenv.cc.cc.lib ];
      };
      fuse = {
        enable = true;
        userAllowOther = true;
      };
      appimage = {
        enable = true;
        binfmt = true;
        # NOTE: This option cures this disease,
        #       """
        #       *: error while loading shared libraries:
        #       lib*: cannot open shared object file:
        #       No such file or directory
        #       """
        package = pkgs.appimage-run.override {
          extraPkgs =
            pkgs: with pkgs; [
              webkitgtk_4_1
              libsoup_3
            ];
        };
      };
    };
  };
  options.common.binaryCompatibility.enable = lib.mkEnableOption "Common binary compatibility options.";
}
