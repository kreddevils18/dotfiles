# Zsh Prompt Configuration
# Powerlevel10k (p10k) theme setup

# ===============================
# Install p10k if not installed
# ===============================
if [[ ! -d "${HOME}/.powerlevel10k" ]]; then
    echo "Installing Powerlevel10k..."
    if command -v git &> /dev/null; then
        git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${HOME}/.powerlevel10k" || {
            echo "Error: Failed to clone Powerlevel10k. Please install manually."
        }
    else
        echo "Error: git is not installed. Please install git first."
    fi
fi

# ===============================
# Source p10k
# ===============================
source "${HOME}/.powerlevel10k/powerlevel10k.zsh-theme"

# ===============================
# p10k Configuration
# ===============================
# To customize your p10k prompt, run: p10k configure
# Or edit ~/.p10k.zsh

# Powerline style for instant prompt (run once: p10k instant)
ZSH_THEME="powerlevel10k/powerlevel10k"

# ===============================
# Install zsh-syntax-highlighting if not installed
# ===============================
if [[ ! -d "${HOME}/.zsh/zsh-syntax-highlighting" ]]; then
    echo "Installing zsh-syntax-highlighting..."
    if command -v git &> /dev/null; then
        git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "${HOME}/.zsh/zsh-syntax-highlighting" || {
            echo "Error: Failed to clone zsh-syntax-highlighting. Please install manually."
        }
    else
        echo "Error: git is not installed. Please install git first."
    fi
fi

# ===============================
# Source zsh-syntax-highlighting
# ===============================
source "${HOME}/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# Disable default p10k configuration to use custom
# typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(
#   os_icon
#   dir
#   vcs
#   newline
#   prompt_char
# )
# typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(
#   status
#   background_jobs
#   command_execution_time
#   load
#   newline
# )
