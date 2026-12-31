{ lib, config, ... }:
let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.desktop.audio.enable = mkEnableOption "Desktop audio with pipewire.";

  config = mkIf config.desktop.audio.enable {
    services.pipewire = {
      enable = true;
      audio.enable = true;
      wireplumber.enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      # BUG: For some reason, enabling jack will
      #      OVERRIDE $LD_LIBRARY_PATH towards it.
      jack.enable = false;
    };
  };
}
