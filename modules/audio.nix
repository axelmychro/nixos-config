{
  services.pipewire = {
    enable = false;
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
}
