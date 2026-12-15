#!/usr/bin/env bash
set -eu

SESSION="pentest"

# Attach to existing session if it already exists
if tmux has-session -t "$SESSION" 2>/dev/null; then
  exec tmux attach-session -t "$SESSION"
fi

# Create session and first window
tmux new-session -d -s "$SESSION" -n "VPN" -c "$HOME"

# Split first window into two panes
tmux split-window -h -t "$SESSION:1" -c "$HOME"

# First window: VPN and system monitor
tmux send-keys -t "$SESSION:1.1" "./runvpn.sh" C-m
tmux send-keys -t "$SESSION:1.2" "htop" C-m

# Create second window
tmux new-window -t "$SESSION" -n "Notes" -c "$HOME"

# Split second window into two panes
tmux split-window -h -t "$SESSION:2" -c "$HOME"

# Second window: notes and terminal
tmux send-keys -t "$SESSION:2.1" "nvim ./infos.md" C-m

# Create third and fourth windows
tmux new-window -t "$SESSION" -n "Workstation1" -c "$HOME"
tmux new-window -t "$SESSION" -n "Workstation2" -c "$HOME"

# Select first window and left pane
tmux select-window -t "$SESSION:1"
tmux select-pane -t "$SESSION:1.1"

# Attach to session
exec tmux attach-session -t "$SESSION"
