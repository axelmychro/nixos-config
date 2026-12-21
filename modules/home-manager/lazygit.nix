{ config, ... }: {
  programs.lazygit = {
    enable = config.programs.git.enable;
    settings = {
      # NOTE: This allows rewording commits.
      git.overrideGpg = true;
    };
  };
}
