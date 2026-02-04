# Shell Setup Guide

This guide explains the shell configuration structure for zsh.

## Structure

```
shell/
├── dot_zshrc         # Main entry point - sourced by ~/.zshrc
└── zsh/
    ├── aliases.zsh   # Custom command aliases
    ├── exports.zsh   # Environment variables
    ├── keybindings.zsh  # Custom key bindings
    └── prompt.zsh    # Prompt configuration
```

## Modules

### dot_zshrc (Main Entry Point)
The main zshrc file that sources all modules. It sets up:
- Zsh options
- Module sourcing
- History configuration

### aliases.zsh
Custom aliases for frequently used commands. Examples:
```zsh
alias ll='ls -la'
alias gs='git status'
```

### exports.zsh
Environment variables and path configurations:
```zsh
export EDITOR='nvim'
export PATH="$HOME/.local/bin:$PATH"
```

### keybindings.zsh
Custom key bindings using `bindkey`:
```zsh
bindkey '^P' up-history
bindkey '^N' down-history
```

### prompt.zsh
Custom prompt configuration:
```zsh
PROMPT='%n@%m %~ %# '
```

## Adding New Modules

1. Create new module in `shell/zsh/`
2. Add sourcing line to `shell/dot_zshrc`:
   ```zsh
   source "$HOME/.dotfiles/shell/zsh/newmodule.zsh"
   ```

## Testing Changes

```bash
# Test without applying
zsh -c 'source shell/dot_zshrc'

# Apply changes
chezmoi apply
```
