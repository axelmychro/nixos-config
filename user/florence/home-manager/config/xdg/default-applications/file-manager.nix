{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  file_managers = {
    cosmic-files = {
      command = "cosmic-files";
      entry = "com.system76.CosmicFiles.desktop";
      # NOTE: Optional to prevent system or home duplicate package.
      package = lib.optional (!osConfig.services.desktopManager.cosmic.enable) pkgs.cosmic-files;
    };
    dolphin = {
      command = "dolphin";
      entry = "org.kde.dolphin.desktop";
      package = [ pkgs.dolphin ];
    };
    nautilus = {
      command = "nautilus";
      entry = "org.gnome.Nautilus.desktop";
      package = [ pkgs.nautilus ];
    };
  };
  default_file_manager = file_managers.${config.default_applications.file_manager.program};
in
{
  config = {
    default_applications.file_manager = {
      inherit (default_file_manager) command entry;
    };
    home.packages = default_file_manager.package;
  };
}
