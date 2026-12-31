session="${session:-main}"

if [[ -n "${NVIM:-}" ]]; then
  exit 1
fi
tmux has-session -t "$session" 2>/dev/null && exec tmux attach -t "$session"

mkdir -p "$HOME/Music"
tmux new-session -c "$HOME" -d -s "$session" -n dashboard cmus
tmux split-window -d -v -t "$session:0.0" btop
tmux split-window -d -h -t "$session:0.0" cava
tmux split-window -d -h -t "$session:0.2" wiremix
mkdir -p "$HOME/Projects"
tmux new-window -c "$HOME/Projects" -n 'projects' -t "$session:1"
mkdir -p "$HOME/Documents"
tmux new-window -c "$HOME/Documents" -n 'docs' -t "$session:2"
exec tmux attach -t "$session"
