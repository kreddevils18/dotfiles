#!/bin/zsh
# Chezmoi installation and setup script

set -e

REPO_URL="https://github.com/kreddevils18/dotfiles.git"

echo "==> Installing chezmoi..."
if ! command -v chezmoi &> /dev/null; then
    brew install chezmoi
else
    echo "Chezmoi already installed"
fi

echo "==> Initializing chezmoi..."
chezmoi init --apply "$REPO_URL"

echo "==> Done! Your dotfiles are now configured."
