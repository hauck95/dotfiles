#!/usr/bin/env bash
# run this: 
# curl -fsSL https://raw.githubusercontent.com/hauck95/dotfiles/main/install.sh | bash
# and you have what this git repo has on your szamito

set -euo pipefail

DOTFILES_REPO="https://github.com/YOUR_USERNAME/dotfiles.git"
DOTFILES_DIR="$(mktemp -d)"

# Clone dotfiles
git clone "$DOTFILES_REPO" "$DOTFILES_DIR"

# Install all config directories
mkdir -p "$HOME/.config"

for config in "$DOTFILES_DIR"/*/; do
    config_name="$(basename "$config")"

    echo "Installing $config_name..."

    mkdir -p "$HOME/.config/$config_name"
    cp -r "$config/." "$HOME/.config/$config_name/"
done

# Install home config files
for config in .bashrc .gitconfig; do
    if [[ -f "$DOTFILES_DIR/$config" ]]; then
        cp "$DOTFILES_DIR/$config" "$HOME/"
    fi
done

# Cleanup
rm -rf "$DOTFILES_DIR"

echo "Dotfiles installed!"
