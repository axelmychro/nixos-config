{ pkgs, ... }: {
  environment.systemPackages = [ pkgs.tuigreet ];
  services.greetd.settings = {
    default_session = {
      command = "/run/current-system/sw/bin/tuigreet --time --cmd sway";
      user = "greeter";
    };
  };
}
