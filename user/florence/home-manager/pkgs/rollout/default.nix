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
    home.packages = [
      (pkgs.writeShellApplication {
        name = "rollout";
        runtimeInputs = with pkgs; [
          btop
          cava
          cmus
          tmux
          wiremix
        ];
        text = ''
          session="${escapeShellArg cfg.session_name}"
          ${builtins.readFile ./default.bash}
        '';
      })
    ];
  };
}
