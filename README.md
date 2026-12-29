# Dotfiles

My macOS terminal and editor setup.

| Path | Tool | Linked to |
|---|---|---|
| `nvim/` | Neovim (LazyVim), see [nvim/README.md](nvim/README.md) | `~/.config/nvim` |
| `ghostty/` | Terminal | `~/.config/ghostty` |
| `zellij/` | Terminal multiplexer | `~/.config/zellij` |
| `starship.toml` | Shell prompt | `~/.config/starship.toml` |
| `claude/` | Claude Code instructions, settings, keys | files in `~/.claude/` |

## Install

```bash
brew install neovim zellij starship
brew install --cask ghostty
# Claude Code: see https://code.claude.com/docs
./install.sh --dry-run   # preview
./install.sh
```

The script can be run again at any time. Correct links are left alone. Anything else in the way is moved to `~/.config-backup/<timestamp>/`, never deleted.

## Shell

For the Starship prompt and Neovim as editor in zsh, add to `~/.zshrc`:

```bash
eval "$(starship init zsh)"
export EDITOR=nvim VISUAL=nvim
```

## Adding a config

Put it in this folder, then add a `link` line to `install.sh`.
