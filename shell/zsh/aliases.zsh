# Zsh Aliases
# Custom command aliases for frequently used commands

# ===============================
# General Shortcuts
# ===============================
alias ll='ls -la'
alias l='ls -la'
alias la='ls -a'
alias lh='ls -lh'
alias ld='ls -ld'

# ===============================
# eza (modern ls replacement)
# ===============================
if command -v eza &> /dev/null; then
    alias ll='eza -la --icons --color=always'
    alias l='eza -la --icons --color=always'
    alias la='eza -a --icons --color=always'
    alias lh='eza -lh --icons --color=always'
    alias ld='eza -ld --icons --color=always'
    alias lt='eza --tree --icons --color=always'
fi

# ===============================
# Navigation Shortcuts
# ===============================
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# ===============================
# Git Aliases
# ===============================
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gpl='git pull'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'
alias gl='git log --oneline'
alias glg='git log --graph --oneline'

# ===============================
# Neovim/Vim Aliases
# ===============================
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias vr='nvim -R'

# ===============================
# Tmux Aliases
# ===============================
alias ta='tmux attach'
alias tn='tmux new'
alias tl='tmux ls'

# ===============================
# Development Shortcuts
# ===============================
alias c='clear'
alias h='history'
alias j='jobs'

# ===============================
# Safety Aliases
# ===============================
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

# ===============================
# macOS Specific
# ===============================
alias o='open'
alias finder='open .'
