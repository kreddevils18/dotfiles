# Codebase Summary

## Overview

Personal dotfiles repository managed with chezmoi. Contains shell, editor, terminal, and system configurations for macOS development environment.

## Project Statistics

| Metric | Value |
|--------|-------|
| Total Files | ~60 |
| Total Lines of Code | ~1,370 (excluding docs, .git) |
| Documentation Files | 1 |
| Shell Scripts | 4 |
| Editor Config Files | 25+ |
| System Config Files | 4 |

## Directory Breakdown

### shell/ (268 LOC)

| File | Lines | Purpose |
|------|-------|---------|
| `dot_zshrc` | 54 | Main entry point, module sourcing, history, completion |
| `zsh/aliases.zsh` | 81 | Command aliases (ls, git, vim, tmux, navigation) |
| `zsh/exports.zsh` | 71 | Environment variables, PATH, EDITOR |
| `zsh/keybindings.zsh` | 62 | Custom zsh key bindings |
| `zsh/prompt.zsh` | 53 | Prompt configuration |

### editor/ (1,370+ LOC)

| Directory | Files | Purpose |
|-----------|-------|---------|
| `vim/` | 1 | Vim configuration |
| `nvim/` | 25+ | Neovim configuration |
| `nvim/lua/core/` | 2 | Core options and keymaps |
| `nvim/lua/plugins/` | 18+ | Plugin configurations |
| `nvim/plugin/` | 1 | Compiled plugin settings |

Neovim Plugins:
- `nvim-cmp` - Autocompletion
- `nvim-treesitter` - Syntax highlighting
- `nvim-tree` - File explorer
- `gitsigns` - Git integration
- `telescope` - Fuzzy finder
- `mason-lspconfig` - LSP support
- `lualine` - Status line
- `barbar` - Tab bar
- `comment` - Comment toggling
- `null-ls` - LSP diagnostics

### terminal/ (33 LOC)

| File | Lines | Purpose |
|------|-------|---------|
| `alacritty/dot_alacritty.toml` | 33 | Terminal emulator config |

### system/ (176 LOC)

| File | Lines | Purpose |
|------|-------|---------|
| `dot_gitconfig` | 23 | Git user config, aliases |
| `dot_tmux.conf` | 39 | Tmux prefix, panes, mouse, plugins |
| `executable_dot_skhdrc` | 78 | Hotkey daemon (skhd) |
| `executable_dot_yabairc` | 33 | Window manager (yabai) |

### scripts/ (38 LOC)

| File | Lines | Purpose |
|------|-------|---------|
| `install-dotfiles.sh` | 24 | Installation script (chezmoi, eza) |
| `sync-dotfiles.sh` | 14 | Sync script |

### docs/ (69 LOC)

| File | Lines | Purpose |
|------|-------|---------|
| `shell-setup-guide.md` | 69 | Shell configuration documentation |

## Key Configuration Files

### chezmoi Configuration

| File | Purpose |
|------|---------|
| `.chezmoiignore` | Patterns to exclude from deployment |
| `.gitignore` | Git ignore patterns |

## File Naming Conventions

| Pattern | Example | Destination |
|---------|---------|-------------|
| `dot_` prefix | `dot_zshrc` | `~/.zshrc` |
| `executable_` prefix | `executable_dot_skhdrc` | `~/.skhdrc` |
| `private_` prefix | `private_dot_config/...` | `~/.config/...` |
| Directory structure | `shell/zsh/aliases.zsh` | `~/.dotfiles/shell/zsh/aliases.zsh` |

## Architecture

```
chezmoi source state
        |
        v
+------------------+
| shell/           | -> ~/.zshrc (entry point)
|   dot_zshrc      |    Sources: aliases, exports, keybindings, prompt
|   zsh/*.zsh      |
+------------------+
+------------------+
| editor/          |
|   nvim/          | -> ~/.config/nvim/
|   vim/           | -> ~/.vimrc
+------------------+
+------------------+
| terminal/        |
|   alacritty/     | -> ~/.config/alacritty/
+------------------+
+------------------+
| system/          |
|   dot_gitconfig  | -> ~/.gitconfig
|   dot_tmux.conf  | -> ~/.tmux.conf
+------------------+
```

## Dependencies

| Tool | Required | Install Method |
|------|----------|----------------|
| chezmoi | Yes | Homebrew |
| zsh | Yes | System |
| Neovim | Yes (recommended) | Homebrew |
| Vim | No (fallback) | System |
| Tmux | Yes | Homebrew |
| eza | Yes | Homebrew |
| skhd | No | Homebrew |
| yabai | No | Homebrew |
| Alacritty | No | Homebrew |
