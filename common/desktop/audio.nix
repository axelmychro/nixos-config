{
  lib,
  config,
  ...
}:
{
  config = lib.mkIf config.common.audio.enable {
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
  options.common.audio.enable = lib.mkEnableOption "Desktop audio (pipewire).";
}
