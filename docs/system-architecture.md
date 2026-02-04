# System Architecture

## Overview

System-level configurations for macOS development environment, including Git, Tmux, window manager, and hotkey daemon.

## Git Configuration

File: `system/dot_gitconfig`

### Structure

```gitconfig
[user]
    name = Your Name
    email = your@email.com

[core]
    editor = nvim
    whitespace = fix

[alias]
    st = status
    co = checkout
    br = branch
    cm = commit
    df = diff
    lg = log --oneline --graph

[init]
    defaultBranch = main
```

### Features

- User identity for commits
- nvim as default editor
- Common git aliases
- Main branch initialization

## Tmux Configuration

File: `system/dot_tmux.conf`

### Key Settings

| Setting | Value | Purpose |
|---------|-------|---------|
| default-terminal | screen-256color | Color support |
| prefix | C-a | Alternative prefix |
| mouse | on | Mouse support |
| mode-keys | vi | VI mode navigation |

### Key Bindings

| Binding | Command | Purpose |
|---------|---------|---------|
| `C-a` | send-prefix | Send prefix |
| `|` | split-window -h | Horizontal split |
| `-` | split-window -v | Vertical split |
| `r` | source-file | Reload config |
| `j/k/l/h` | resize-pane | Resize panes |
| `m` | resize-pane -Z | Zoom pane |
| `v` | begin-selection | Begin selection (vi) |
| `y` | copy-selection | Copy selection (vi) |

### Plugins (TPM)

| Plugin | Purpose |
|--------|---------|
| tmux-plugins/tpm | Plugin manager |
| tmux-plugins/tmux-sensible | Sensible defaults |
| christoomey/vim-tmux-navigator | Vim/Tmux navigation |

## Window Manager (yabai)

File: `system/executable_dot_yabairc`

### Features

| Feature | Description |
|---------|-------------|
| Window tiling | Automatic tiling management |
| Focus management | Keyboard navigation |
| Window operations | Move, resize, swap |
| Spaces | Multi-desktop support |

### Configuration Areas

- General settings (focus, floating)
- Window rules (applications to float)
- Key bindings (window operations)
- Spaces configuration

### Usage

```bash
# Start yabai
yabai --start-service

# Restart yabai
yabai --restart-service

# Check status
yabai --query
```

## Hotkey Daemon (skhd)

File: `system/executable_dot_skhdrc`

### Features

| Feature | Description |
|---------|-------------|
| Window focus | Cycle between windows |
| Space切换 | Switch between spaces |
| Application launch | Quick app access |
| Custom actions | User-defined shortcuts |

### Configuration Format

```
<modifier> = :: command
```

### Example Bindings

| Binding | Action |
|---------|--------|
| `alt - h` | Focus left window |
| `alt - j` | Focus below window |
| `alt - k` | Focus above window |
| `alt - l` | Focus right window |

### Managing skhd

```bash
# Start skhd
skhd --start-service

# Restart skhd
skhd --restart-service

# Reload config
skhd --reload

# Stop skhd
skhd --stop-service
```

## Integration Points

### Tmux + Vim/Tmux Navigator

The `vim-tmux-navigator` plugin enables seamless navigation between:
- Tmux panes
- Vim splits
- Neovim terminal buffers

### yabai + skhd

| Tool | Role |
|------|------|
| yabai | Window layout and management |
| skhd | Global hotkey interpretation |

### Git + Shell Integration

- Shell aliases for common git commands
- Git status in prompt (via prompt.zsh)
- Neovim as default git editor

## System Architecture Diagram

```
macOS Desktop
      |
      +-- Window Manager (yabai)
      |      |
      |      +-- skhd (hotkey daemon)
      |      |      |
      |      |      +-- Window focus/operations
      |      |      +-- Space navigation
      |      |      +-- Application launch
      |      |
      |      +-- Terminal (Alacritty)
      |             |
      |             +-- Shell (zsh)
      |             |      |
      |             |      +-- dot_zshrc
      |             |      +-- aliases.zsh
      |             |      +-- exports.zsh
      |             |      +-- keybindings.zsh
      |             |      +-- prompt.zsh
      |             |
      |             +-- Tmux
      |                    |
      |                    +-- dot_tmux.conf
      |                    +-- Plugins (TPM)
      |                    |
      |                    +-- Neovim
      |                           |
      |                           +-- init.lua
      |                           +-- lua/core/
      |                           +-- lua/plugins/
      |
      +-- Git
             |
             +-- dot_gitconfig
```

## Dependencies

| Component | Depends On | Purpose |
|-----------|------------|---------|
| yabai | macOS | Window management |
| skhd | macOS | Hotkey daemon |
| Tmux | Terminal | Terminal multiplexer |
| Neovim | Tmux (optional) | Vim integration |
| TPM | Tmux | Plugin management |

## Performance Considerations

| Configuration | Optimization |
|--------------|---------------|
| Tmux escape-time | 10ms for responsiveness |
| Tmux mouse mode | On-demand rendering |
| zsh completion | Lazy loading |
| yabai | Configured for performance |
