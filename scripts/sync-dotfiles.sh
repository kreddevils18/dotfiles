#!/bin/zsh
# Sync dotfiles changes with chezmoi

set -e

echo "==> Applying dotfiles changes..."
chezmoi apply

echo "==> Reviewing changes..."
git status

echo "==> Staging changes..."
git add .

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "No changes to commit."
    exit 0
fi

echo "==> Syncing with repository..."
# Check if remote is configured
if ! git remote get-url origin &> /dev/null; then
    echo "Error: No remote origin configured. Run 'git remote add origin <url>' first."
    exit 1
fi

git commit -m "$(date '+%Y-%m-%d %H:%M') - sync dotfiles"
git push

echo "==> Done! Dotfiles synced successfully."
