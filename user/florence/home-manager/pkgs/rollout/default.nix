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
          session=${escapeShellArg cfg.session_name}
          if tmux has-session -t "$session" 2>/dev/null; then
          	exec tmux attach -t "$session"
          fi
          tmux new-session -c "$HOME" -d -s "$session" -n dashboard cmus
          tmux split-window -d -v -t "$session:0.0" btop
          tmux split-window -d -h -t "$session:0.0" cava
          tmux split-window -d -h -t "$session:0.2" wiremix
          tmux new-window -c "$HOME/.local/src/nixos-config" -n 'nixos!' -t "$session:1"
          tmux new-window -c "$HOME/Projects" -n 'projects' -t "$session:2"
          exec tmux attach -t "$session"
        '';
      })
    ];
  };
}
