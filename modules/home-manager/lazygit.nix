{ config, pkgs, ... }: {
  # BUG: `programs.lazygit` options will give you headache.

  home.packages = if config.programs.git.enable then [ pkgs.lazygit ] else [ ];

  xdg.configFile."lazygit/config.yml" = {
    force = true;
    text = ''
      git:
        overrideGpg: true
    '';
  };
}
