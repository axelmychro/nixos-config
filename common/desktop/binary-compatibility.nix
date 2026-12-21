{
  lib,
  pkgs,
  config,
  ...
}:
{
  options.common.binary_compatibility.enable = lib.mkEnableOption "Binary compatibility.";

  config = lib.mkIf config.common.binary_compatibility.enable {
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
}
