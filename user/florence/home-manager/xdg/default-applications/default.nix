{ lib, ... }:
let
  inherit (lib) mkOption;
  inherit (lib.types) attrsOf str;
in
{
  options.default_applications = mkOption {
    type = attrsOf (
      lib.types.submodule {
        options = {
          program = mkOption {
            type = str;
            description = "Selected default application.";
          };
          command = mkOption {
            type = str;
            readOnly = true;
            description = "Executable command of the selected default application.";
          };
          entry = mkOption {
            type = str;
            readOnly = true;
            description = "Desktop entry for the selected default application.";
          };
        };
      }
    );
    default = { };
  };
  imports = [
    ./web-browser.nix
    ./file-manager.nix
    ./mail-client.nix
    ./audio-player.nix
    ./video-player.nix
    ./image-viewer.nix
    ./calendar.nix
    ./terminal-emulator.nix
    ./text-editor.nix
  ];
}
