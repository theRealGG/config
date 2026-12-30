#!/usr/bin/env bash
# Installs the tools these configs need. Safe to run repeatedly.
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is missing. Install it from https://brew.sh and run this again." >&2
  exit 1
fi

for formula in neovim ripgrep fd fzf bat eza lazygit gh node tree-sitter-cli mermaid-cli starship zellij jq; do
  if brew list --formula "$formula" >/dev/null 2>&1; then
    echo "ok       $formula"
  else
    echo "install  $formula"
    brew install "$formula"
  fi
done

if [ -d /Applications/Ghostty.app ] || brew list --cask ghostty >/dev/null 2>&1; then
  echo "ok       ghostty"
else
  brew install --cask ghostty
fi

if command -v rustup >/dev/null 2>&1; then
  rustup component add rust-analyzer clippy
fi

# Oh My Zsh and the two extra plugins used in zsh/zshrc
clone() {
  if [ -d "$2" ]; then
    echo "ok       ${2##*/}"
  else
    git clone --depth 1 "$1" "$2"
  fi
}
clone https://github.com/ohmyzsh/ohmyzsh "$HOME/.oh-my-zsh"
clone https://github.com/zsh-users/zsh-autosuggestions "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
clone https://github.com/fdellwing/zsh-bat "$HOME/.oh-my-zsh/custom/plugins/zsh-bat"
clone https://github.com/Aloxaf/fzf-tab "$HOME/.oh-my-zsh/custom/plugins/fzf-tab"
