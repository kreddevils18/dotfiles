#!/bin/zsh
# Sync dotfiles changes with chezmoi

set -e

echo "==> Applying dotfiles changes..."
chezmoi apply

echo "==> Syncing with repository..."
git add .
git commit -m "$(date '+%Y-%m-%d %H:%M') - sync dotfiles"
git push

echo "==> Done! Dotfiles synced successfully."
