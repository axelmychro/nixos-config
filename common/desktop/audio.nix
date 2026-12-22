{ lib, config, ... }: {
  options.common.audio.enable = lib.mkEnableOption "Desktop audio with pipewire.";

  config = lib.mkIf config.common.audio.enable {
    services.pipewire = {
      enable = lib.mkForce true;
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
