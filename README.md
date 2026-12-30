# Dotfiles

My macOS terminal and editor setup.

| Path | Tool | Linked to |
|---|---|---|
| `nvim/` | Neovim (LazyVim), see [nvim/README.md](nvim/README.md) | `~/.config/nvim` |
| `ghostty/` | Terminal | `~/.config/ghostty` |
| `zellij/` | Terminal multiplexer | `~/.config/zellij` |
| `starship.toml` | Shell prompt | `~/.config/starship.toml` |
| `zsh/zshrc` | Shell | `~/.zshrc` |
| `zsh/fzf.zsh` | fzf keys, colours, previews | sourced by `zshrc` |
| `claude/` | Claude Code instructions, settings, keys | files in `~/.claude/` |

## Install

```bash
./install-tools.sh       # Homebrew packages
./install.sh --dry-run   # preview links
./install.sh
```

Claude Code is installed separately: https://code.claude.com/docs

The script can be run again at any time. Correct links are left alone. Anything else in the way is moved to `~/.config-backup/<timestamp>/`, never deleted.

## Shell

zsh with Oh My Zsh, Starship and fzf. Secrets and machine-only settings live in `zsh/zshrc.local`, which git ignores and `install.sh` links to `~/.zshrc.local`. It is not in the repo, so copy it over by hand on a new machine.

## Adding a config

Put it in this folder, then add a `link` line to `install.sh`.
