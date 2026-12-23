{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkDefault mkIf;
in
{
  # NOTE: Codeberg is advanced enough to accept ssh signatures, GitHub is not, so use gpg.
  programs.git = {
    enable = mkDefault true;
    settings.commit.gpgSign = mkDefault true;
  };

  # BUG: `programs.lazygit` options will give you headache.
  home.packages = lib.lists.optionals config.programs.git.enable [ pkgs.lazygit ];
  xdg.configFile."lazygit/config.yml" = mkIf config.programs.git.enable (mkDefault {
    force = true;
    source = (pkgs.formats.yaml { }).generate "lazygit-config.yml" {
      git.overrideGpg = true;
    };
  });
}
