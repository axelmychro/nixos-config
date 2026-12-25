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
  options.qt_env.enable = mkEnableOption "Development environment for Qt Creator";
  config = mkIf config.qt_env.enable {
    home = {
      sessionVariables.QT_PLUGIN_PATH = "/run/current-system/sw/qt-6/plugins";
      packages = with pkgs; [
        gcc
        gdb
        gnumake
        cmake
        qt6.qtbase
        qt6.qttools
        qt6.qtdeclarative
        qt6.qt5compat
        qt6.qtwebengine # This contains the WebEngineWidgets config
        qtcreator
      ];
    };
  };
}
