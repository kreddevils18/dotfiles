# Zsh Prompt Configuration
# Custom prompt setup

# ===============================
# Colors
# ===============================
autoload -Uz colors
colors

# ===============================
# Prompt Symbols
# ===============================
# Exit code symbol
local exit_code="%(?..%{$fg[red]%}%? ↵%{$reset_color%})"

# Git branch indicator (if in git repo)
local git_branch='$(git branch --show-current 2>/dev/null | sed "s/.*/ (%s)/")'

# ===============================
# Right Prompt (Time)
# ===============================
RPROMPT='%D{%H:%M}'

# ===============================
# Left Prompt
# ===============================
# Format: [user@host path]%
# Green for normal user, red for root
if [[ $UID -eq 0 ]]; then
    PROMPT='%{$fg[red]%}%n@%m%{$reset_color%} %{$fg[blue]%}%~%{$reset_color%}%# '
else
    PROMPT='%{$fg[green]%}%n@%m%{$reset_color%} %{$fg[blue]%}%~%{$reset_color%}%# '
fi

# ===============================
# Secondary Prompt (Continuation)
# ===============================
PROMPT2='%_> '

# ===============================
# Right Prompt (when using RPROMPT)
# ===============================
# Uncomment for alternate right-side info
# RPROMPT='${git_branch}${exit_code}'
