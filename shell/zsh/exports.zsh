# Zsh Exports
# Environment variables and path configurations

# ===============================
# Editor Configuration
# ===============================
export EDITOR='nvim'
export VISUAL='nvim'
export VIMRC="${HOME}/.vimrc"

# ===============================
# Pager Configuration
# ===============================
export PAGER='less'
export MANPAGER='nvim +Man!'

# ===============================
# Path Extensions
# ===============================
# Local bin directories
export PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}"
export PATH="${HOME}/.cargo/bin:${PATH}"
export PATH="${HOME}/.go/bin:${PATH}"
export PATH="${HOME}/.npm-global/bin:${PATH}"

# ===============================
# Language Settings
# ===============================
export LANG='en_US.UTF-8'
export LC_ALL='en_US.UTF-8'
export LC_CTYPE='en_US.UTF-8'

# ===============================
# Homebrew Settings (macOS)
# ===============================
if [[ "$(uname)" == "Darwin" ]]; then
    export HOMEBREW_PREFIX="/opt/homebrew"
    export PATH="${HOMEBREW_PREFIX}/bin:${PATH}"
    export PATH="${HOMEBREW_PREFIX}/sbin:${PATH}"
fi

# ===============================
# Development Settings
# ===============================
# Python
export PYTHONPATH="${HOME}/.local/lib/python3.11/site-packages:${PYTHONPATH}"

# Node.js
export NPM_CONFIG_PREFIX="${HOME}/.npm-global"

# Rust
export CARGO_HOME="${HOME}/.cargo"
export RUSTUP_HOME="${HOME}/.rustup"

# ===============================
# Terminal Settings
# ===============================
export TERM='xterm-256color'
export COLORTERM='truecolor'

# ===============================
# Tmux Configuration
# ===============================
export TMUX_TMPDIR="${TMPDIR}"

# ===============================
# Misc
# ===============================
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export DOTFILES="${HOME}/.dotfiles"
