#!/usr/bin/env bash
# Symlinks the configs in this folder into place. Safe to run repeatedly.
#   ./install.sh            create the links
#   ./install.sh --dry-run  only show what would happen
set -euo pipefail

DRY_RUN=0
case "${1:-}" in
  "") ;;
  -n | --dry-run) DRY_RUN=1 ;;
  *) echo "Usage: $0 [--dry-run]" >&2; exit 1 ;;
esac

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP="$HOME/.config-backup/$(date +%Y%m%d-%H%M%S)-$$"

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "      would run: $*"
  else
    "$@"
  fi
}

# link <path in this folder> <destination>
link() {
  local src="$REPO/$1" dst="$2" saved

  if [ ! -e "$src" ]; then
    echo "skip  $1 (not in this folder)"
    return
  fi

  # Already the same file or folder, directly or through a linked parent
  if [ "$dst" -ef "$src" ]; then
    echo "ok    $dst"
    return
  fi

  if [ -e "$dst" ] || [ -L "$dst" ]; then
    saved="$BACKUP/${dst#"$HOME"/}"
    echo "back  $dst -> $saved"
    run mkdir -p "$(dirname "$saved")"
    run mv "$dst" "$saved"
  fi

  echo "link  $dst -> $src"
  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
}

link nvim                    "$CONFIG/nvim"
link ghostty                 "$CONFIG/ghostty"
link zellij                  "$CONFIG/zellij"
link starship.toml           "$CONFIG/starship.toml"
link zsh/zshrc               "${ZDOTDIR:-$HOME}/.zshrc"
link zsh/zshrc.local         "$HOME/.zshrc.local"
# Single files, because ~/.claude also holds history and credentials
link claude/CLAUDE.md        "$HOME/.claude/CLAUDE.md"
link claude/settings.json    "$HOME/.claude/settings.json"
link claude/keybindings.json "$HOME/.claude/keybindings.json"

missing=""
for tool in nvim ghostty zellij starship claude; do
  command -v "$tool" >/dev/null 2>&1 || missing="$missing $tool"
done
if [ -n "$missing" ]; then
  echo
  echo "Not found on PATH:$missing"
fi
