#!/usr/bin/env bash

SESSION="pentest"

# Avoid creating a duplicate session
if tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux attach-session -t "$SESSION"
    exit 0
fi

# Create session and first window
tmux new-session -d -s "$SESSION" -n "VPN" -c "$HOME"

# Split first window into left and right panes
tmux split-window -h -t "$SESSION:1" -c "$HOME"

# Left pane: VPN
tmux send-keys -t "$SESSION:1.1" "./runvpn.sh" C-m

# Right pane: btop or htop
tmux send-keys -t "$SESSION:1.2" "htop" C-m

# Create second window
tmux new-window -t "$SESSION" -n "Notes" -c "$HOME"

# Split second window into left and right panes
tmux split-window -h -t "$SESSION:2" -c "$HOME"

# Left pane: Neovim
tmux send-keys -t "$SESSION:2.1" "nvim ./infos.md" C-m

# Create third window
tmux new-window -t "$SESSION" -n "Workstation1" -c "$HOME"

# Create fourth window
tmux new-window -t "$SESSION" -n "Workstation2" -c "$HOME"

# Select first window and left pane
tmux select-window -t "$SESSION:1"
tmux select-pane -t "$SESSION:1.1"

# Attach to session
tmux attach-session -t "$SESSION"

