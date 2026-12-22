{ config, pkgs, ... }: {
  # NOTE:: Codeberg is advanced enough to accept ssh signatures, GitHub is not, so use gpg.
  programs.git.settings.commit.gpgSign = true;

  # BUG: `programs.lazygit` options will give you headache.
  home.packages = if config.programs.git.enable then [ pkgs.lazygit ] else [ ];
  xdg.configFile."lazygit/config.yml" =
    if config.programs.git.enable then
      {
        force = true;
        text = ''
          git:
            overrideGpg: true
        '';
      }
    else
      { };
}
