{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = lib.mkIf config.common.binary_compatibility.enable {
    environment = {
      # NOTE: This is to fix the missing libraries required by programs.
      #       They were not actually missing, the path to them were.
      #sessionVariables.LD_LIBRARY_PATH = "$NIX_LD_LIBRARY_PATH";
      systemPackages = with pkgs; [
        binutils
        steam-run
      ];
    };
    programs = {
      nix-ld = {
        enable = true;
        #libraries = [ pkgs.stdenv.cc.cc.lib ];
      };
      fuse = {
        enable = true;
        userAllowOther = true;
      };
      appimage = {
        enable = true;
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
        binfmt = true;
      };
    };
  };
  options.common.binary_compatibility.enable = lib.mkEnableOption "Common binary compatibility options.";
}
