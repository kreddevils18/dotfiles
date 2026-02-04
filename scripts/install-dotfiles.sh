#!/bin/zsh
# Chezmoi installation and setup script

set -e

REPO_URL="https://github.com/kreddevils18/dotfiles.git"

echo "==> Installing dependencies..."
if ! command -v chezmoi &> /dev/null; then
    brew install chezmoi
else
    echo "Chezmoi already installed"
fi

if ! command -v eza &> /dev/null; then
    brew install eza
else
    echo "eza already installed"
fi

echo "==> Initializing chezmoi..."
# Check network connectivity
if ! curl -s --connect-timeout 5 https://github.com > /dev/null; then
    echo "Error: No network connectivity. Please check your connection and try again."
    exit 1
fi
chezmoi init --apply "$REPO_URL"

echo "==> Done! Your dotfiles are now configured."
