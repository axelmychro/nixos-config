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
  options.common.development.qt.enable = mkEnableOption "Development environment with Qt Creator";
  config = mkIf config.common.development.qt.enable {
    environment = {
      sessionVariables.QT_PLUGIN_PATH = "/run/current-system/sw/qt-6/plugins";
      systemPackages = with pkgs; [
        gcc
        qt6.qtbase
        qt6.qttools
        qt6.qtdeclarative
        qt6.qt5compat
        qt6.qtwebengine # This contains the WebEngineWidgets config
        cmake
        gnumake
        gdb
        qtcreator
      ];
    };
  };
}
