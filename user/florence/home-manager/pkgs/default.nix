{ lib, ... }: {
  imports = [ ./rollout ];

  programs.rollout.enable = lib.mkDefault true;
}
