{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.rollout;
  inherit (lib)
    escapeShellArg
    mkEnableOption
    mkIf
    mkOption
    ;
  inherit (lib.types) str;
  inherit (lib.lists) optional;
in
{
  options.programs.rollout = {
    enable = mkEnableOption "Script to jumpstart my workflow.";
    session_name = mkOption {
      type = str;
      default = "main";
      description = "Name of the tmux session created by rollout.";
    };
  };

  config = mkIf cfg.enable {
    programs.tmux.enable = true;
    home.packages = [
      (pkgs.writeShellApplication {
        name = "rollout";
        runtimeInputs = optional (!config.programs.tmux.enable) (with pkgs; [ tmux ]);
        text = ''
          session="${escapeShellArg cfg.session_name}"
          ${builtins.readFile ./default.bash}
        '';
      })
    ];
  };
}
