# Zsh Keybindings
# Custom key bindings using bindkey

# ===============================
# Emacs-like Bindings (Default)
# ===============================
bindkey -e

# ===============================
# Navigation Bindings
# ===============================
# Beginning/end of line
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line

# Delete character
bindkey '^D' delete-char

# Clear screen
bindkey '^L' clear-screen

# ===============================
# History Bindings
# ===============================
# Up/Down arrow for history search
bindkey '^P' up-history
bindkey '^N' down-history

# Reverse history search (like Ctrl+R)
bindkey '^R' history-incremental-search-backward
bindkey '^F' history-incremental-search-forward

# ===============================
# Word Navigation
# ===============================
# Ctrl+Left/Right for word navigation
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Alt+Backspace to delete word
bindkey '^[^?' backward-kill-word

# ===============================
# Completion Bindings
# ===============================
# Accept completion
bindkey '^I' complete-word

# ===============================
# Tmux-style Navigation (Alt+Arrow)
# ===============================
bindkey '^[Od' backward-word
bindkey '^[Oc' forward-word

# ===============================
# Kill/Yank Bindings
# ===============================
# Kill to end of line
bindkey '^K' kill-line

# Yank last argument
bindkey '^Y' yank-last-arg
