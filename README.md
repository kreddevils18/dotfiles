# Dotfiles Project Overview

## Description
Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/), a dotfile manager that provides:
- Declarative configuration
- Password manager integration
- Cross-platform support
- Git-based version control

## Structure

```
dotfiles/
├── docs/                  # Documentation
├── shell/                # Shell configurations (zsh)
├── editor/                # Editor configs (vim, nvim)
├── terminal/              # Terminal configs (Alacritty, iTerm2)
├── system/                # System-wide configs
├── scripts/               # Utility scripts
└── .chezmoiignore        # chezmoi ignore patterns
```

## Quick Start

### Prerequisites
- [chezmoi](https://www.chezmoi.io/install)
- Git
- Zsh (default shell)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/dotfiles.git $HOME/.local/share/chezmoi

# Initialize chezmoi
chezmoi init

# Apply configurations
chezmoi apply
```

## Shell Configuration

### Zsh Setup
Zsh configuration is modularized:
- `shell/dot_zshrc` - Main entry point
- `shell/zsh/aliases.zsh` - Custom aliases
- `shell/zsh/exports.zsh` - Environment variables
- `shell/zsh/keybindings.zsh` - Key bindings
- `shell/zsh/prompt.zsh` - Prompt configuration

## Editor Configuration

### Neovim
Located in `editor/nvim/`:
- `init.lua` - Entry point
- `lua/` - Plugin configurations
- `plugin/` - Plugin compiled settings

### Vim
Located in `editor/vim/`:
- `dot_vimrc` - Main vim configuration

## Terminal Configuration

### Alacritty
Located in `terminal/alacritty/`:
- `dot_alacritty.toml` - Alacritty configuration

### iTerm2
Located in `terminal/iterm2/`:
- Import instructions in setup guide

## System Configuration

### Included Configs
- `system/dot_gitconfig` - Git configuration
- `system/dot_tmux.conf` - Tmux configuration
- `system/executable_dot_skhdrc` - skhd hotkey daemon
- `system/executable_dot_yabairc` - yabai window manager

## Maintenance

### Sync Changes
```bash
# Apply changes to home directory
chezmoi apply

# Commit changes to repository
git add .
git commit -m "describe changes"
git push
```

### Add New Dotfile
```bash
chezmoi add ~/.config/newfile
```

### Edit Existing Dotfile
```bash
chezmoi edit ~/.vimrc
```
