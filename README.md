# Dotfiles Project

Personal development environment configuration managed with [chezmoi](https://www.chezmoi.io/).

## Overview

| Aspect | Details |
|--------|---------|
| Manager | chezmoi |
| Shell | zsh |
| Editor | Neovim, Vim |
| Terminal | Alacritty |
| Platform | macOS |

## Directory Structure

```
dotfiles/
├── docs/                  # Documentation
├── shell/                 # Shell configurations
│   ├── dot_zshrc          # Main zsh entry point
│   └── zsh/               # Zsh modules
│       ├── aliases.zsh    # Command aliases
│       ├── exports.zsh    # Environment variables
│       ├── keybindings.zsh # Key bindings
│       └── prompt.zsh     # Prompt configuration
├── editor/                # Editor configurations
│   ├── vim/               # Vim configs
│   └── nvim/              # Neovim configs
│       ├── init.lua       # Entry point
│       ├── lua/
│       │   ├── core/      # Core settings
│       │   └── plugins/   # Plugin configs
│       └── plugin/        # Compiled plugins
├── terminal/              # Terminal configs
│   └── alacritty/
├── system/               # System configs
│   ├── dot_gitconfig      # Git configuration
│   ├── dot_tmux.conf      # Tmux configuration
│   ├── executable_dot_skhdrc  # skhd hotkeys
│   └── executable_dot_yabairc  # yabai window manager
├── scripts/              # Utility scripts
│   ├── install-dotfiles.sh
│   └── sync-dotfiles.sh
├── .chezmoiignore        # chezmoi ignore patterns
└── .gitignore
```

## Quick Start

### Prerequisites

- chezmoi
- Git
- zsh
- Homebrew (macOS)

### Installation

```bash
# Run the installation script
zsh scripts/install-dotfiles.sh
```

Or manually:

```bash
# Clone and initialize
git clone https://github.com/kreddevils18/dotfiles.git $HOME/.local/share/chezmoi
chezmoi init
chezmoi apply
```

## Shell Configuration

Modular zsh setup with dynamic module sourcing:

| Module | Purpose |
|--------|---------|
| `dot_zshrc` | Entry point, sources all modules |
| `aliases.zsh` | Command shortcuts (ls, git, vim, tmux) |
| `exports.zsh` | Editor, PATH, and environment settings |
| `keybindings.zsh` | Custom zsh key bindings |
| `prompt.zsh` | Custom prompt with git status |

Key features:
- eza as modern `ls` replacement (when available)
- vi-mode keybindings
- History deduplication
- Enhanced completion

## Editor Configuration

### Neovim

Plugin-based configuration using Packer:

| Plugin | Purpose |
|--------|---------|
| nvim-cmp | Autocompletion |
| LSP/mason-lspconfig | Language server support |
| nvim-treesitter | Syntax highlighting |
| nvim-tree | File explorer |
| gitsigns | Git integration |
| telescope | Fuzzy finder |
| lualine | Status line |
| barbar | Tab bar |
| comment | Comment toggling |

### Vim

Minimal vim configuration in `editor/vim/dot_vimrc`.

## System Configuration

| Config | Purpose |
|--------|---------|
| `dot_gitconfig` | Git user, aliases, and settings |
| `dot_tmux.conf` | Tmux prefix, panes, mouse, plugins |
| `dot_skhdrc` | Hotkey daemon for macOS |
| `dot_yabairc` | Window manager configuration |

## Terminal

Alacritty configuration with:
- 256-color support
- Custom font settings
- Window dimensions

## Maintenance

### Sync Changes

```bash
# Apply local changes to chezmoi source
chezmoi add ~/.config/file

# Apply chezmoi to home directory
chezmoi apply

# Push to repository
git add .
git commit -m "describe changes"
git push
```

### Testing

```bash
# Test shell changes without applying
zsh -c 'source ~/.dotfiles/shell/dot_zshrc'
```

## Resources

- [chezmoi documentation](https://www.chezmoi.io/)
- [Neovim documentation](https://neovim.io/)
- [Tmux documentation](https://tmux.github.io/)
