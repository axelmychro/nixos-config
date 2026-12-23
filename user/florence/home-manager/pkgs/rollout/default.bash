session="${session:-main}"
tmux has-session -t "$session" 2>/dev/null && exec tmux attach -t "$session"
tmux new-session -c "$HOME" -d -s "$session" -n dashboard cmus
tmux split-window -d -v -t "$session:0.0" btop
tmux split-window -d -h -t "$session:0.0" cava
tmux split-window -d -h -t "$session:0.2" wiremix
tmux new-window -c "$HOME/.local/src/nixos-config" -n 'nix' -t "$session:1"
tmux new-window -c "$HOME/Projects" -n 'projects' -t "$session:2"
exec tmux attach -t "$session"
