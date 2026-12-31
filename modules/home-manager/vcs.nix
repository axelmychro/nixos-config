{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkDefault mkIf optionals;
  cfg = config.programs.git;
in
{
  # NOTE: Codeberg is advanced enough to accept ssh signatures, GitHub is not, so use gpg.
  programs.git = {
    enable = mkDefault true;
    settings.commit.gpgSign = mkDefault true;
  };

  # BUG: `programs.lazygit` options are broken as hell and will give you headache, tust install through packages.
  home.packages = optionals cfg.enable (
    with pkgs;
    [
      lazygit
      github-cli
    ]
  );
  xdg.configFile."lazygit/config.yml" = mkIf cfg.enable (mkDefault {
    force = true;
    source = (pkgs.formats.yaml { }).generate "lazygit-config.yml" { git.overrideGpg = true; };
  });
}
