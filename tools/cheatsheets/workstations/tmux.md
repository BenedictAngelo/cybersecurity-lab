# tmux Cheatsheet

> A practical reference for managing terminal sessions, windows, panes, and persistent command-line workflows.

## Table of Contents

1. [Introduction](#1-introduction)
2. [Installation](#2-installation)
3. [Understanding tmux Architecture](#3-understanding-tmux-architecture)
4. [Basic Usage and Syntax](#4-basic-usage-and-syntax)
5. [Prefix Key](#5-prefix-key)
6. [Session Management](#6-session-management)
7. [Window Management](#7-window-management)
8. [Pane Management](#8-pane-management)
9. [Navigation and Layouts](#9-navigation-and-layouts)
10. [Copy Mode and Scrollback](#10-copy-mode-and-scrollback)
11. [Clipboard Integration](#11-clipboard-integration)
12. [Command Execution](#12-command-execution)
13. [Configuration](#13-configuration)
14. [Status Bar Customization](#14-status-bar-customization)
15. [Environment and Shell Integration](#15-environment-and-shell-integration)
16. [Scripting and Automation](#16-scripting-and-automation)
17. [Practical Workstation Workflows](#17-practical-workstation-workflows)
18. [Troubleshooting](#18-troubleshooting)
19. [Security Considerations](#19-security-considerations)
20. [Quick Reference](#20-quick-reference)
21. [References](#21-references)

---

## 1. Introduction

### What is tmux?

`tmux` (Terminal Multiplexer) allows you to run and manage multiple terminal sessions inside a single terminal window.

Instead of opening several terminal emulator windows, you can organize your work into:

- **Sessions:** Independent work environments.
- **Windows:** Separate terminal workspaces inside a session.
- **Panes:** Multiple terminal areas inside a window.

tmux is particularly useful for:

- Linux workstation administration.
- Remote server administration over SSH.
- Running long-lived processes.
- Development and debugging.
- Network troubleshooting.
- Penetration-testing lab workflows.
- Monitoring multiple services simultaneously.

### Why use tmux?

Without tmux, closing an SSH connection generally terminates the interactive shell and its foreground processes.

With tmux, you can detach from a session while leaving its processes running. You can reconnect later and continue where you left off.

For example:

```bash
tmux new -s lab
```

Start working, then detach:

```text
Ctrl+b, then d
```

Later, reconnect:

```bash
tmux attach -t lab
```

Your session remains available as long as the tmux server and relevant processes remain alive.

---

## 2. Installation

### Debian / Ubuntu

```bash
sudo apt update
sudo apt install tmux
```

### Fedora

```bash
sudo dnf install tmux
```

### Arch Linux

```bash
sudo pacman -S tmux
```

### openSUSE

```bash
sudo zypper install tmux
```

### NixOS / Nix

Install through Nix:

```bash
nix shell nixpkgs#tmux
```

Or add it to your NixOS configuration:

```nix
environment.systemPackages = with pkgs; [
  tmux
];
```

For Home Manager:

```nix
programs.tmux.enable = true;
```

You can also manage tmux through a dedicated Home Manager configuration:

```nix
programs.tmux = {
  enable = true;
  terminal = "tmux-256color";
};
```

### Verify installation

```bash
tmux -V
```

Display available options:

```bash
tmux -h
```

Display all available tmux commands:

```bash
tmux list-commands
```

---

## 3. Understanding tmux Architecture

Understanding the architecture makes tmux considerably easier to use.

### The hierarchy

```text
tmux Server
│
├── Session: development
│   │
│   ├── Window 0: editor
│   │   ├── Pane 0: Neovim
│   │   └── Pane 1: Shell
│   │
│   ├── Window 1: terminal
│   │   └── Pane 0: Shell
│   │
│   └── Window 2: monitoring
│       ├── Pane 0: Process monitor
│       └── Pane 1: System logs
│
└── Session: security-lab
    │
    ├── Window 0: enumeration
    │   ├── Pane 0: Nmap
    │   └── Pane 1: Gobuster
    │
    └── Window 1: notes
        └── Pane 0: Shell
```

### Server

The tmux server manages all sessions, windows, and panes.

- Usually starts automatically when you create your first session.
- Continues running when clients detach.
- Manages the processes running inside tmux.
- Can host multiple independent sessions.

### Session

A session represents an independent workspace.

For example:

```text
development
security-lab
system-admin
```

Each session can contain multiple windows.

### Window

A window is similar to a tab in a terminal emulator.

For example:

```text
Session: development

[0] editor
[1] terminal
[2] logs
```

Each window can contain multiple panes.

### Pane

A pane is an individual terminal area inside a window.

For example:

```text
+----------------------+----------------------+
|                      |                      |
|       Neovim         |       Shell          |
|                      |                      |
+----------------------+----------------------+
|                                             |
|                 Build output                |
|                                             |
+---------------------------------------------+
```

Each pane has its own pseudo-terminal and runs its own shell or command.

### Client

A client is the terminal interface attached to a tmux session.

You can attach multiple clients to the same session, potentially from different terminals.

### Important distinction

| Component | Purpose                                   |
| --------- | ----------------------------------------- |
| Server    | Manages tmux resources                    |
| Client    | Terminal interface attached to a session  |
| Session   | Independent workspace                     |
| Window    | Terminal tab                              |
| Pane      | Split terminal                            |
| Shell     | Command interpreter running inside a pane |

---

## 4. Basic Usage and Syntax

### Start tmux

```bash
tmux
```

Create a named session:

```bash
tmux new -s development
```

Create a session with a named first window:

```bash
tmux new -s development -n editor
```

Create a session with a specific starting directory:

```bash
tmux new -s development -c ~/Projects
```

Create a detached session:

```bash
tmux new -d -s background
```

### General command syntax

```bash
tmux [options] command [arguments]
```

Examples:

```bash
tmux new -s work
tmux ls
tmux attach -t work
tmux kill-session -t work
```

Most tmux commands can be executed in three ways:

1. Directly from your regular shell using `tmux command`.
2. Through the tmux command prompt.
3. Through a keyboard shortcut.

Open the tmux command prompt:

```text
Ctrl+b :
```

Then enter:

```text
new-window
```

### Command aliases

Many tmux commands have shorter aliases.

| Full command     | Alias          |
| ---------------- | -------------- |
| `new-session`    | `new`          |
| `attach-session` | `attach`, `a`  |
| `list-sessions`  | `ls`           |
| `kill-session`   | `kill-session` |
| `new-window`     | `neww`         |
| `split-window`   | `splitw`       |
| `select-window`  | `selectw`      |
| `list-windows`   | `lsw`          |
| `list-panes`     | `lsp`          |
| `list-keys`      | `lsk`          |
| `list-commands`  | `lscm`         |

---

## 5. Prefix Key

The prefix key is a special keyboard combination that tells tmux to interpret the next key as a tmux command rather than passing it directly to the application running inside the pane.

The default prefix is:

```text
Ctrl+b
```

For example:

```text
Ctrl+b, then c
```

Creates a new window.

You do not need to hold `Ctrl+b` while pressing `c`. Press the prefix, release it, and then press the command key.

### Essential prefix shortcuts

| Shortcut        | Description                               |
| --------------- | ----------------------------------------- |
| `Ctrl+b ?`      | Show all key bindings                     |
| `Ctrl+b :`      | Open command prompt                       |
| `Ctrl+b d`      | Detach from session                       |
| `Ctrl+b t`      | Display a clock                           |
| `Ctrl+b [`      | Enter copy mode                           |
| `Ctrl+b ]`      | Paste tmux buffer                         |
| `Ctrl+b r`      | Reload configuration only if custom-bound |
| `Ctrl+b Ctrl+b` | Send the prefix to the application        |

**Note:** `Ctrl+b r` is not a default reload binding. You can configure it yourself.

---

## 6. Session Management

Sessions allow you to separate different activities without opening multiple terminal windows.

### Create sessions

```bash
tmux new -s development
tmux new -s security-lab
tmux new -s administration
```

Create a detached session:

```bash
tmux new -d -s monitoring
```

Create a session with a specific window name:

```bash
tmux new -s development -n editor
```

Create a session if it does not exist, or attach if it does:

```bash
tmux new -As development
```

### List sessions

```bash
tmux ls
```

Or:

```bash
tmux list-sessions
```

Example output:

```text
development: 2 windows
security-lab: 3 windows
monitoring: 1 windows
```

### Attach to a session

Attach to the most recently used available session:

```bash
tmux attach
```

Attach to a named session:

```bash
tmux attach -t development
```

Short form:

```bash
tmux a -t development
```

Attach and detach other clients:

```bash
tmux attach -d -t development
```

### Detach from a session

Keyboard shortcut:

```text
Ctrl+b d
```

From the shell or tmux command prompt:

```bash
tmux detach
```

Detaching does not terminate the session.

### Switch between sessions

Inside tmux:

```text
Ctrl+b s
```

Displays a session selection menu.

Or use the command prompt:

```text
Ctrl+b :
switch-client -t security-lab
```

From outside tmux:

```bash
tmux switch -t development
```

### Rename a session

Keyboard shortcut:

```text
Ctrl+b $
```

Or:

```bash
tmux rename-session -t development workstation
```

### Kill a session

```bash
tmux kill-session -t development
```

Kill the current session:

```bash
tmux kill-session
```

### Kill all sessions and stop the server

```bash
tmux kill-server
```

**Warning:** This terminates every tmux session managed by that server, including their running processes.

### Session management reference

| Command                          | Description             |
| -------------------------------- | ----------------------- |
| `tmux new -s name`               | Create a named session  |
| `tmux new -d -s name`            | Create detached session |
| `tmux ls`                        | List sessions           |
| `tmux attach -t name`            | Attach to session       |
| `tmux new -As name`              | Create or attach        |
| `tmux detach`                    | Detach client           |
| `tmux rename-session -t old new` | Rename session          |
| `tmux kill-session -t name`      | Terminate session       |
| `tmux kill-server`               | Stop tmux server        |

---

## 7. Window Management

Windows are terminal tabs within a session.

### Create a window

Keyboard:

```text
Ctrl+b c
```

Command:

```bash
tmux new-window
```

Create a named window:

```bash
tmux new-window -n terminal
```

Create a window in a specific directory:

```bash
tmux new-window -n projects -c ~/Projects
```

### Rename current window

Keyboard:

```text
Ctrl+b ,
```

Command:

```bash
tmux rename-window editor
```

### Navigate between windows

| Shortcut   | Description                  |
| ---------- | ---------------------------- |
| `Ctrl+b n` | Next window                  |
| `Ctrl+b p` | Previous window              |
| `Ctrl+b 0` | Switch to window 0           |
| `Ctrl+b 1` | Switch to window 1           |
| `Ctrl+b 2` | Switch to window 2           |
| `Ctrl+b l` | Switch to last active window |
| `Ctrl+b w` | Open window selection tree   |

### List windows

```bash
tmux list-windows
```

### Select a window

```bash
tmux select-window -t 0
```

Or select by name:

```bash
tmux select-window -t editor
```

### Move a window

Keyboard:

```text
Ctrl+b .
```

Prompts for a new window index.

Command:

```bash
tmux move-window -t 3
```

### Swap windows

```bash
tmux swap-window -s 0 -t 1
```

### Close a window

Keyboard:

```text
Ctrl+b &
```

You will be asked to confirm.

Command:

```bash
tmux kill-window
```

Close a specific window:

```bash
tmux kill-window -t 2
```

### Window management reference

| Shortcut     | Description            |
| ------------ | ---------------------- |
| `Ctrl+b c`   | Create window          |
| `Ctrl+b ,`   | Rename window          |
| `Ctrl+b &`   | Close window           |
| `Ctrl+b n`   | Next window            |
| `Ctrl+b p`   | Previous window        |
| `Ctrl+b 0-9` | Select window by index |
| `Ctrl+b l`   | Last active window     |
| `Ctrl+b w`   | Window tree            |
| `Ctrl+b .`   | Move window            |

---

## 8. Pane Management

Panes let you divide one window into multiple terminal areas.

### Split horizontally

```text
Ctrl+b %
```

Creates left and right panes.

Command:

```bash
tmux split-window -h
```

### Split vertically

```text
Ctrl+b "
```

Creates top and bottom panes.

Command:

```bash
tmux split-window -v
```

### Split in a specific directory

```bash
tmux split-window -h -c ~/Projects
```

### Navigate between panes

| Shortcut       | Description                |
| -------------- | -------------------------- |
| `Ctrl+b Up`    | Move to pane above         |
| `Ctrl+b Down`  | Move to pane below         |
| `Ctrl+b Left`  | Move to pane on the left   |
| `Ctrl+b Right` | Move to pane on the right  |
| `Ctrl+b o`     | Move to next pane          |
| `Ctrl+b q`     | Display pane numbers       |
| `Ctrl+b ;`     | Switch to last active pane |

### Resize panes

Use these shortcuts:

| Shortcut            | Description                        |
| ------------------- | ---------------------------------- |
| `Ctrl+b Ctrl+Up`    | Resize upward                      |
| `Ctrl+b Ctrl+Down`  | Resize downward                    |
| `Ctrl+b Ctrl+Left`  | Resize left                        |
| `Ctrl+b Ctrl+Right` | Resize right                       |
| `Ctrl+b Alt+Up`     | Resize upward by a larger amount   |
| `Ctrl+b Alt+Down`   | Resize downward by a larger amount |
| `Ctrl+b Alt+Left`   | Resize left by a larger amount     |
| `Ctrl+b Alt+Right`  | Resize right by a larger amount    |

Command-line resizing:

```bash
tmux resize-pane -U 5
tmux resize-pane -D 5
tmux resize-pane -L 5
tmux resize-pane -R 5
```

The number specifies the number of cells to resize.

### Zoom a pane

```text
Ctrl+b z
```

Temporarily makes the active pane occupy the entire window.

Press the same shortcut again to restore the previous layout.

### Close a pane

```text
Ctrl+b x
```

Confirm when prompted.

Alternatively:

```bash
exit
```

Or:

```bash
tmux kill-pane
```

### Break a pane into a new window

```text
Ctrl+b !
```

This moves the active pane into its own window.

### Swap panes

Swap with the previous pane:

```text
Ctrl+b {
```

Swap with the next pane:

```text
Ctrl+b }
```

Command:

```bash
tmux swap-pane -U
tmux swap-pane -D
```

### Synchronize panes

Synchronizing panes sends your keyboard input to every pane in the current window.

Enable:

```bash
tmux set-window-option synchronize-panes on
```

Disable:

```bash
tmux set-window-option synchronize-panes off
```

Toggle:

```bash
tmux set-window-option synchronize-panes
```

**Important:** Use this carefully. Commands entered in one pane will be sent to all panes in that window. This can be useful when managing multiple authorized lab machines, but it can also cause unintended commands to run on every target.

### Pane management reference

| Shortcut        | Description             |
| --------------- | ----------------------- |
| `Ctrl+b %`      | Split left/right        |
| `Ctrl+b "`      | Split top/bottom        |
| `Ctrl+b arrows` | Navigate panes          |
| `Ctrl+b o`      | Next pane               |
| `Ctrl+b q`      | Show pane numbers       |
| `Ctrl+b z`      | Zoom pane               |
| `Ctrl+b x`      | Close pane              |
| `Ctrl+b !`      | Move pane to new window |
| `Ctrl+b {`      | Swap with previous pane |
| `Ctrl+b }`      | Swap with next pane     |

---

## 9. Navigation and Layouts

tmux provides several predefined layouts for arranging panes.

### Available layouts

| Layout                     | Description                                         |
| -------------------------- | --------------------------------------------------- |
| `even-horizontal`          | Panes distributed horizontally                      |
| `even-vertical`            | Panes distributed vertically                        |
| `main-horizontal`          | One large top pane with smaller panes below         |
| `main-vertical`            | One large left pane with smaller panes on the right |
| `tiled`                    | Panes arranged in a grid                            |
| `main-horizontal-mirrored` | Main pane at the bottom                             |
| `main-vertical-mirrored`   | Main pane on the right                              |

### Cycle through layouts

```text
Ctrl+b Space
```

Repeatedly pressing Space cycles through the available layouts.

### Set a specific layout

```bash
tmux select-layout even-horizontal
tmux select-layout even-vertical
tmux select-layout main-horizontal
tmux select-layout main-vertical
tmux select-layout tiled
```

### Evenly distribute panes

```bash
tmux select-layout tiled
```

### Display pane numbers

```text
Ctrl+b q
```

tmux briefly displays numbers inside the panes.

Press the corresponding number to select a pane.

### Select a pane by index

```bash
tmux select-pane -t 0
```

### List panes

```bash
tmux list-panes
```

Display detailed pane information:

```bash
tmux list-panes -a
```

### Navigate through the session tree

```text
Ctrl+b s
```

Opens the session selection tree.

```text
Ctrl+b w
```

Opens the window selection tree, including sessions and windows.

---

## 10. Copy Mode and Scrollback

Copy mode lets you navigate previous terminal output, search text, and copy content.

This is especially useful when commands produce long output, such as:

- Nmap scans.
- System logs.
- Debugging output.
- Package installation logs.
- Long command results.

### Enter copy mode

```text
Ctrl+b [
```

### Exit copy mode

```text
q
```

### Scroll through output

With the default Emacs-style key bindings:

| Shortcut      | Description     |
| ------------- | --------------- |
| `Up` / `Down` | Move one line   |
| `Page Up`     | Scroll upward   |
| `Page Down`   | Scroll downward |
| `Ctrl+s`      | Search forward  |
| `Ctrl+r`      | Search backward |
| `q`           | Exit copy mode  |

With vi-style key bindings:

| Shortcut | Description                |
| -------- | -------------------------- |
| `h`      | Move left                  |
| `j`      | Move down                  |
| `k`      | Move up                    |
| `l`      | Move right                 |
| `g`      | Go to beginning of history |
| `G`      | Go to end of history       |
| `/`      | Search forward             |
| `?`      | Search backward            |
| `n`      | Next search result         |
| `N`      | Previous search result     |
| `Ctrl+u` | Scroll half a page up      |
| `Ctrl+d` | Scroll half a page down    |
| `q`      | Exit copy mode             |

### Copy text with vi-style bindings

1. Enter copy mode:

   ```text
   Ctrl+b [
   ```

2. Move to the beginning of the text.
3. Press `Space` to begin selecting.
4. Move the cursor to select the desired text.
5. Press `Enter` to copy and exit copy mode.

Paste the copied text:

```text
Ctrl+b ]
```

### Copy mode configuration

Set vi-style navigation:

```bash
tmux setw -g mode-keys vi
```

Set Emacs-style navigation:

```bash
tmux setw -g mode-keys emacs
```

### Increase scrollback history

By default, tmux retains a limited amount of scrollback history per pane.

Increase it to 50,000 lines:

```bash
tmux set-option -g history-limit 50000
```

For persistent configuration, add it to `~/.tmux.conf`.

---

## 11. Clipboard Integration

tmux maintains its own paste buffers. These are separate from your desktop's system clipboard.

### List available buffers

```bash
tmux list-buffers
```

### Display a buffer

```bash
tmux show-buffer
```

### Paste the most recent buffer

```bash
tmux paste-buffer
```

Or:

```text
Ctrl+b ]
```

### Delete buffers

Delete the most recent buffer:

```bash
tmux delete-buffer
```

Delete all buffers:

```bash
tmux clear-history
```

Note: `clear-history` clears pane scrollback history, not the paste-buffer list. To delete all paste buffers, use:

```bash
tmux list-buffers -F '#{buffer_name}' | while read -r buffer; do
  tmux delete-buffer -b "$buffer"
done
```

### Linux clipboard tools

For X11:

```bash
sudo apt install xclip
```

Copy text:

```bash
echo "Hello tmux" | xclip -selection clipboard
```

For Wayland:

```bash
sudo apt install wl-clipboard
```

Copy text:

```bash
echo "Hello tmux" | wl-copy
```

Paste:

```bash
wl-paste
```

### Configure tmux clipboard integration

For Wayland with vi-style copy mode:

```tmux
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "wl-copy"
```

For X11:

```tmux
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "xclip -in -selection clipboard"
```

For macOS:

```tmux
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "pbcopy"
```

For WSL:

```tmux
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "clip.exe"
```

Depending on your terminal emulator and tmux version, OSC 52 clipboard support may also be available, including over SSH. Clipboard behavior depends on terminal configuration and security permissions.

---

## 12. Command Execution

tmux commands can be executed directly from the shell or through its internal command prompt.

### Open the command prompt

```text
Ctrl+b :
```

### Display all available commands

```bash
tmux list-commands
```

### Display keyboard bindings

```bash
tmux list-keys
```

Inside tmux:

```text
Ctrl+b ?
```

### Execute a command in a pane

Create a new window and execute a command:

```bash
tmux new-window "htop"
```

Create a detached window:

```bash
tmux new-window -d -n monitor "htop"
```

Create a pane running a command:

```bash
tmux split-window -h "watch -n 2 uptime"
```

### Send keystrokes to a pane

```bash
tmux send-keys -t 0 "pwd" Enter
```

Send a command to a specific pane:

```bash
tmux send-keys -t development:0.1 "ls -la" Enter
```

### Capture pane output

Capture visible pane content:

```bash
tmux capture-pane -p
```

Capture all available history:

```bash
tmux capture-pane -p -S -
```

Save pane output to a file:

```bash
tmux capture-pane -p -S - > terminal-output.txt
```

This can be useful for recording command output during authorized lab exercises.

---

## 13. Configuration

tmux configuration is stored in:

```text
~/.tmux.conf
```

The configuration file contains tmux commands that are executed when the tmux server starts.

### Create the configuration file

```bash
touch ~/.tmux.conf
```

Edit it:

```bash
nvim ~/.tmux.conf
```

### Reload configuration

From inside tmux:

```text
Ctrl+b :
```

Then:

```text
source-file ~/.tmux.conf
```

Or from the shell:

```bash
tmux source-file ~/.tmux.conf
```

### Recommended starter configuration

The following is a practical configuration for a Linux workstation.

```tmux
# ==========================================
# GENERAL SETTINGS
# ==========================================

# Enable mouse support
set -g mouse on

# Increase scrollback history
set -g history-limit 50000

# Start window and pane numbering from 1
set -g base-index 1
setw -g pane-base-index 1

# Automatically renumber windows after closing one
set -g renumber-windows on

# Enable focus events
set -g focus-events on

# Enable terminal colors
set -g default-terminal "tmux-256color"

# Enable RGB color support when the outer terminal supports it
set -as terminal-features ",*:RGB"

# Reduce escape sequence delay
set -sg escape-time 10


# ==========================================
# KEY BINDINGS
# ==========================================

# Change prefix to Ctrl+a
unbind C-b
set -g prefix C-a
bind C-a send-prefix

# Reload configuration
bind r source-file ~/.tmux.conf \; display-message "Config reloaded"

# Split panes using easier shortcuts
unbind '"'
unbind %
bind | split-window -h
bind - split-window -v

# Vim-style pane navigation
bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R

# Vim-style pane resizing
bind -r H resize-pane -L 5
bind -r J resize-pane -D 5
bind -r K resize-pane -U 5
bind -r L resize-pane -R 5

# Use Alt+Arrow keys to navigate panes without prefix
bind -n M-Left select-pane -L
bind -n M-Right select-pane -R
bind -n M-Up select-pane -U
bind -n M-Down select-pane -D

# Toggle pane zoom
bind z resize-pane -Z

# Synchronize panes
bind e setw synchronize-panes

# Switch windows using Alt+number
bind -n M-1 select-window -t 1
bind -n M-2 select-window -t 2
bind -n M-3 select-window -t 3
bind -n M-4 select-window -t 4
bind -n M-5 select-window -t 5


# ==========================================
# COPY MODE
# ==========================================

# Use vi-style navigation
setw -g mode-keys vi

# Vi-style copy selection
bind -T copy-mode-vi v send-keys -X begin-selection
bind -T copy-mode-vi y send-keys -X copy-selection-and-cancel


# ==========================================
# STATUS BAR
# ==========================================

set -g status on
set -g status-interval 5
set -g status-position bottom

set -g status-left-length 30
set -g status-right-length 60

set -g status-left "#[bold]#S #[default]"
set -g status-right "%Y-%m-%d %H:%M"

setw -g window-status-current-format " #I:#W "
setw -g window-status-format " #I:#W "

# Highlight active pane
set -g pane-border-style "fg=colour238"
set -g pane-active-border-style "fg=colour39"

# Display pane numbers briefly
set -g display-panes-time 1500
```

**Important configuration notes:**

- This configuration changes the default prefix from `Ctrl+b` to `Ctrl+a`.
- All examples in this document use the default `Ctrl+b` unless otherwise stated.
- The RGB terminal feature setting should be adjusted if your terminal does not support true color.
- The clipboard bindings above copy into tmux's internal buffer. Add a system clipboard binding separately if required.
- Some settings and terminal features depend on your tmux version.

### Useful configuration options

| Option             | Purpose                                   |
| ------------------ | ----------------------------------------- |
| `mouse`            | Enable mouse support                      |
| `history-limit`    | Maximum scrollback lines                  |
| `base-index`       | First window index                        |
| `pane-base-index`  | First pane index                          |
| `renumber-windows` | Renumber windows automatically            |
| `escape-time`      | Escape sequence delay                     |
| `default-terminal` | Terminal type inside tmux                 |
| `status`           | Enable or disable status bar              |
| `status-interval`  | Status update interval                    |
| `status-position`  | Status bar position                       |
| `mode-keys`        | Copy mode navigation style                |
| `automatic-rename` | Automatically rename windows              |
| `remain-on-exit`   | Keep pane visible after its process exits |

### Check configuration options

```bash
tmux show-options -g
```

Show window options:

```bash
tmux show-options -gw
```

Show server information:

```bash
tmux info
```

---

## 14. Status Bar Customization

The status bar displays information about the current tmux environment.

By default, it appears at the bottom of the terminal.

### Enable or disable the status bar

```bash
tmux set -g status on
tmux set -g status off
```

### Change its position

```bash
tmux set -g status-position top
```

Or:

```bash
tmux set -g status-position bottom
```

### Display current session name

```tmux
set -g status-left "#S"
```

### Display date and time

```tmux
set -g status-right "%Y-%m-%d %H:%M"
```

### Common formatting variables

| Variable                  | Description            |
| ------------------------- | ---------------------- |
| `#S`                      | Session name           |
| `#I`                      | Window index           |
| `#W`                      | Window name            |
| `#P`                      | Pane index             |
| `#H`                      | Hostname               |
| `#T`                      | Pane title             |
| `#{pane_current_path}`    | Current pane directory |
| `#{pane_current_command}` | Current pane command   |
| `#{session_name}`         | Session name           |
| `#{window_name}`          | Window name            |

Example:

```tmux
set -g status-left "#S"
set -g status-right "#H | %Y-%m-%d %H:%M"
```

### Status bar colors

```tmux
set -g status-style "bg=colour235,fg=colour250"
```

Active window:

```tmux
setw -g window-status-current-style "bg=colour39,fg=colour0,bold"
```

Inactive window:

```tmux
setw -g window-status-style "fg=colour245"
```

---

## 15. Environment and Shell Integration

tmux runs shells inside its panes and maintains environment information for its server and sessions.

### Set the default shell

```tmux
set -g default-shell /bin/zsh
```

Or:

```tmux
set -g default-shell /bin/bash
```

Find the shell path:

```bash
command -v zsh
command -v bash
```

### Set the default working directory

```tmux
new-session -c ~/Projects
```

For newly created windows, you can use:

```tmux
bind c new-window -c "#{pane_current_path}"
```

For splits:

```tmux
bind | split-window -h -c "#{pane_current_path}"
bind - split-window -v -c "#{pane_current_path}"
```

### Set the default terminal

```tmux
set -g default-terminal "tmux-256color"
```

The terminal emulator outside tmux must support the terminal features being advertised. Check the available terminfo entry:

```bash
infocmp tmux-256color
```

### Display the current environment

Inside a pane:

```bash
env
```

Display tmux environment:

```bash
tmux show-environment
```

Display a specific variable:

```bash
tmux show-environment PATH
```

---

## 16. Scripting and Automation

One of tmux's most useful features is its ability to create repeatable terminal workspaces.

You can automate session creation, window creation, pane splitting, and command execution.

### Create a development workspace

```bash
#!/usr/bin/env bash

SESSION="development"

# Create session if it does not already exist
tmux has-session -t "$SESSION" 2>/dev/null

if [ $? -ne 0 ]; then
    tmux new-session -d -s "$SESSION" -n editor

    # Create terminal window
    tmux new-window -t "$SESSION" -n terminal

    # Create monitoring window
    tmux new-window -t "$SESSION" -n monitoring

    # Start monitoring command
    tmux send-keys -t "$SESSION:monitoring" "htop" Enter

    # Return to editor window
    tmux select-window -t "$SESSION:editor"
fi

# Attach to session
tmux attach -t "$SESSION"
```

### Create a multi-pane window

```bash
tmux new-session -d -s workstation

# Split horizontally
tmux split-window -h -t workstation

# Split the right pane vertically
tmux split-window -v -t workstation:0.1

# Select the first pane
tmux select-pane -t workstation:0.0

# Attach
tmux attach -t workstation
```

### Run commands in detached sessions

```bash
tmux new-session -d -s monitoring
tmux send-keys -t monitoring "watch -n 2 uptime" Enter
```

### Check whether a session exists

```bash
tmux has-session -t monitoring 2>/dev/null
```

### Run a command only if a session does not exist

```bash
if ! tmux has-session -t monitoring 2>/dev/null; then
    tmux new-session -d -s monitoring
fi
```

### Create a reusable session launcher

Save as `~/bin/dev-session`:

```bash
#!/usr/bin/env bash

SESSION="development"

if ! tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux new-session -d -s "$SESSION" -n editor -c ~/Projects

    tmux new-window -t "$SESSION" -n terminal -c ~/Projects

    tmux new-window -t "$SESSION" -n monitoring
    tmux send-keys -t "$SESSION:monitoring" "htop" Enter
fi

tmux attach -t "$SESSION"
```

Make it executable:

```bash
chmod +x ~/bin/dev-session
```

Run:

```bash
dev-session
```

---

## 17. Practical Workstation Workflows

### Workflow 1: Software development

A simple development layout:

```text
Session: development

Window 1: editor
+----------------------+----------------------+
|                      |                      |
|       Neovim         |       Shell          |
|                      |                      |
+----------------------+----------------------+

Window 2: monitoring
+---------------------------------------------+
|                  htop                       |
+---------------------------------------------+
```

Suggested setup:

```bash
tmux new -s development -n editor
```

Split the editor window:

```text
Ctrl+b %
```

Create monitoring window:

```text
Ctrl+b c
```

Run:

```bash
htop
```

### Workflow 2: Network troubleshooting

```text
Session: networking

Window 1: diagnostics
+----------------------+----------------------+
| ping                 | traceroute           |
+----------------------+----------------------+
| ss -tulpn            | ip route             |
+----------------------+----------------------+

Window 2: packet-capture
+---------------------------------------------+
| tcpdump                                     |
+---------------------------------------------+

Window 3: notes
+---------------------------------------------+
| Documentation                               |
+---------------------------------------------+
```

Useful commands:

```bash
ip addr
ip route
ss -tulpn
ping -c 4 1.1.1.1
traceroute example.com
```

### Workflow 3: Authorized penetration-testing lab

```text
Session: security-lab

Window 1: enumeration
+----------------------+----------------------+
| Nmap                 | Gobuster             |
+----------------------+----------------------+

Window 2: research
+----------------------+----------------------+
| SearchSploit         | Notes                |
+----------------------+----------------------+

Window 3: documentation
+---------------------------------------------+
| Lab findings and observations               |
+---------------------------------------------+
```

Example setup:

```bash
tmux new -s security-lab -n enumeration
```

Create a second window:

```text
Ctrl+b c
```

Rename it:

```text
Ctrl+b ,
```

Create a third window for notes:

```text
Ctrl+b c
```

This approach keeps enumeration, research, and documentation organized in one persistent workspace.

Only run scanning and testing commands against systems you own or are explicitly authorized to assess.

### Workflow 4: Remote SSH administration

Start a persistent session on the remote machine:

```bash
ssh user@server
tmux new -s administration
```

Run your administrative commands.

Detach:

```text
Ctrl+b d
```

Disconnect SSH.

Later, reconnect:

```bash
ssh user@server
tmux attach -t administration
```

The remote tmux server preserves the session independently of your local SSH client.

### Workflow 5: Multiple servers

You can use separate windows or panes for multiple SSH connections:

```bash
tmux new -s infrastructure
```

Create windows:

```text
Ctrl+b c
```

Connect to each server:

```bash
ssh user@server1
```

Create another window:

```text
Ctrl+b c
```

Connect:

```bash
ssh user@server2
```

Use the window shortcuts to switch between them.

---

## 18. Troubleshooting

### Problem: Sessions disappear

Check whether the tmux server is running:

```bash
tmux ls
```

If no sessions exist, the server may have exited or been terminated.

Remember that tmux is not a persistent service manager. Processes may still terminate because of system shutdowns, server restarts, resource limits, or explicit termination.

### Problem: Configuration changes are not applied

Reload:

```bash
tmux source-file ~/.tmux.conf
```

Check for configuration errors:

```bash
tmux show-options -g
```

For a clean restart, terminate the server and start tmux again:

```bash
tmux kill-server
tmux
```

Warning: this kills all sessions.

### Problem: Colors look incorrect

Check the terminal type:

```bash
echo "$TERM"
```

Inside tmux, it should commonly be:

```text
tmux-256color
```

Check terminfo:

```bash
infocmp tmux-256color
```

Make sure your outer terminal supports the features configured in tmux.

### Problem: Mouse support does not work

Enable it:

```bash
tmux set -g mouse on
```

Or add:

```tmux
set -g mouse on
```

to `~/.tmux.conf`.

### Problem: Clipboard does not work

Check whether the required clipboard utility is installed:

```bash
command -v wl-copy
command -v xclip
```

Check whether the outer terminal supports OSC 52 clipboard integration.

### Problem: SSH terminal behaves strangely

Check:

```bash
echo "$TERM"
```

Check whether the remote system has a matching terminfo entry.

If the terminal type is unsupported, install the appropriate terminfo definition or use a compatible terminal type supported by both environments.

### Problem: Cannot attach to a session

List available sessions:

```bash
tmux ls
```

Check the exact session name:

```bash
tmux attach -t session-name
```

If the session does not exist, create it:

```bash
tmux new -s session-name
```

---

## 19. Security Considerations

tmux is a productivity tool, but it also manages persistent shells and processes. Consider the following:

### Session persistence

Detaching does not stop processes.

A forgotten session may continue running commands, network connections, or monitoring tasks.

Inspect active sessions:

```bash
tmux ls
```

### Shared sessions

Multiple clients can attach to the same session.

Anyone with sufficient access to the tmux server's Unix socket can potentially interact with its sessions.

Do not assume a detached session is private from other users with equivalent permissions.

### Socket permissions

tmux uses Unix-domain sockets to communicate with its server.

Inspect the socket directory:

```bash
tmux display-message -p "#{socket_path}"
```

Check the permissions of the resulting socket and its containing directory.

### Sensitive terminal output

Avoid leaving credentials, API keys, tokens, or other sensitive information visible in terminal scrollback or captured output.

Remember that pane history can retain previous output.

### SSH and remote sessions

tmux does not replace SSH encryption or authentication.

Use secure SSH configuration and ensure that remote accounts have appropriate permissions.

### Synchronize panes

When enabled, synchronized panes send the same input to multiple panes.

Double-check the active window and synchronization state before entering commands, particularly when multiple remote systems are connected.

---

## 20. Quick Reference

### Essential commands

| Command                         | Description             |
| ------------------------------- | ----------------------- |
| `tmux`                          | Start tmux              |
| `tmux new -s name`              | Create named session    |
| `tmux new -d -s name`           | Create detached session |
| `tmux ls`                       | List sessions           |
| `tmux attach -t name`           | Attach to session       |
| `tmux new -As name`             | Create or attach        |
| `tmux kill-session -t name`     | Kill session            |
| `tmux kill-server`              | Stop server             |
| `tmux list-windows`             | List windows            |
| `tmux list-panes`               | List panes              |
| `tmux list-keys`                | List key bindings       |
| `tmux list-commands`            | List commands           |
| `tmux source-file ~/.tmux.conf` | Reload configuration    |

### Essential keyboard shortcuts

| Shortcut        | Description               |
| --------------- | ------------------------- |
| `Ctrl+b c`      | New window                |
| `Ctrl+b ,`      | Rename window             |
| `Ctrl+b &`      | Close window              |
| `Ctrl+b n`      | Next window               |
| `Ctrl+b p`      | Previous window           |
| `Ctrl+b 0-9`    | Select window             |
| `Ctrl+b %`      | Split horizontally        |
| `Ctrl+b "`      | Split vertically          |
| `Ctrl+b arrows` | Navigate panes            |
| `Ctrl+b o`      | Next pane                 |
| `Ctrl+b q`      | Show pane numbers         |
| `Ctrl+b z`      | Zoom pane                 |
| `Ctrl+b x`      | Close pane                |
| `Ctrl+b !`      | Move pane into new window |
| `Ctrl+b Space`  | Cycle layouts             |
| `Ctrl+b [`      | Enter copy mode           |
| `Ctrl+b ]`      | Paste buffer              |
| `Ctrl+b d`      | Detach session            |
| `Ctrl+b s`      | Session tree              |
| `Ctrl+b w`      | Window tree               |
| `Ctrl+b ?`      | Show shortcuts            |
| `Ctrl+b :`      | Command prompt            |

### Essential configuration

```tmux
set -g mouse on
set -g history-limit 50000
set -g base-index 1
setw -g pane-base-index 1
set -g renumber-windows on
set -g default-terminal "tmux-256color"
setw -g mode-keys vi
```

---

## 21. References

Official documentation and further reading:

- [tmux GitHub Repository](https://github.com/tmux/tmux)
- [tmux Official Wiki](https://github.com/tmux/tmux/wiki)
- [tmux Getting Started Guide](https://github.com/tmux/tmux/wiki/Getting-Started)
- [tmux Manual Page](https://man7.org/linux/man-pages/man1/tmux.1.html)
- [tmux Command Reference](https://man.openbsd.org/tmux.1)
- [tmux Configuration Documentation](https://github.com/tmux/tmux/wiki/Getting-Started#configuring-tmux)

---

**Final note:** You do not need to memorize every tmux command. Start with session management, window navigation, pane splitting, copy mode, and configuration. Those fundamentals cover most everyday workstation and remote-administration workflows.
