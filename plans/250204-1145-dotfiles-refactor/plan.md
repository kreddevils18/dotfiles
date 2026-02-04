# Dotfiles Refactoring Plan

## Overview
Refactor the dotfiles project with best practices for chezmoi, adding proper structure and documentation.

## Current State
```
dotfiles/
├── dot_autopair.vim
├── dot_gitconfig
├── dot_tmux.conf
├── dot_vimrc
├── executable_dot_skhdrc
├── executable_dot_yabairc
└── private_dot_config/nvim/
```

## Target Structure
```
dotfiles/
├── README.md                    # Project documentation
├── docs/                        # Documentation files
├── shell/                       # Shell configurations
│   ├── dot_zshrc
│   └── zsh/
│       ├── aliases.zsh
│       ├── exports.zsh
│       ├── keybindings.zsh
│       └── prompt.zsh
├── editor/                       # Editor configurations
│   ├── vim/
│   └── nvim/
├── terminal/                    # Terminal configurations
│   └── alacritty/
├── system/                       # System-wide configurations
├── scripts/                      # Utility scripts
└── .chezmoiignore               # chezmoi ignore patterns
```

## Phases

### Phase 1: Create Documentation Foundation
- [ ] Add README.md with project overview
- [ ] Add docs/project-overview.md
- [ ] Create docs/shell-setup-guide.md

### Phase 2: Reorganize Shell Configuration
- [ ] Create shell/dot_zshrc as main entry point
- [ ] Extract aliases to shell/zsh/aliases.zsh
- [ ] Extract exports to shell/zsh/exports.zsh
- [ ] Extract keybindings to shell/zsh/keybindings.zsh
- [ ] Extract prompt to shell/zsh/prompt.zsh

### Phase 3: Reorganize Editor Configuration
- [ ] Create editor/vim/dot_vimrc
- [ ] Move editor/nvim/lua/ to editor/nvim/lua/
- [ ] Consolidate vim plugins configuration

### Phase 4: Add Terminal Configuration
- [ ] Add terminal/alacritty/dot_alacritty.toml

### Phase 5: Add Installation Scripts
- [ ] Create scripts/install.sh
- [ ] Create scripts/sync.sh

## Status
- **Phase 1**: Pending
- **Phase 2**: Pending
- **Phase 3**: Pending
- **Phase 4**: Pending
- **Phase 5**: Pending
