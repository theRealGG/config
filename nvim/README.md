# Neovim config

[LazyVim](https://www.lazyvim.org) setup for Go, TypeScript, Python, Rust and C# in medium to large projects.

## Requirements

- Neovim 0.11.2+, Git, a C compiler, `tree-sitter` CLI, a Nerd Font
- `brew install ripgrep fd lazygit node gh mermaid-cli`
- Go, Python and .NET toolchains as needed
- Rust: `rustup component add rust-analyzer clippy`
- `gh auth login` for GitHub PRs and issues

## Layout

| Path | Contents |
|---|---|
| `init.lua` | Entry point, adds Homebrew to `PATH` |
| `lazyvim.json` | Enabled LazyVim extras (manage with `:LazyExtras`) |
| `lua/config/` | Plugin manager, options, keymaps, autocmds |
| `lua/plugins/lsp.lua` | Language server settings |
| `lua/plugins/c_sharp.lua` | Roslyn, CSharpier, netcoredbg |
| `lua/plugins/coding.lua` | Copilot keys, completion, bracket motions |
| `lua/plugins/editor.lua` | Explorer and picker filters, colour highlights |
| `lua/plugins/git.lua` | Diffview, inline blame |
| `lua/plugins/mermaid.lua` | Mermaid highlighting and preview |
| `lua/plugins/ui.lua`, `theme.lua` | Dashboard, bars, Catppuccin Frappé |
| `lua/plugins/treesitter.lua` | Extra parsers |

## Languages

| Language | Server |
|---|---|
| Go | `gopls` |
| TypeScript / JavaScript | `vtsls`, ESLint, Prettier (only with a Prettier config) |
| Python | `basedpyright`, `ruff` |
| Rust | `rust-analyzer` with Clippy |
| C# | Roslyn, CSharpier |

## Keys

Leader is `Space`. Press it and wait to see all bindings.

### Files and search

| Key | Action |
|---|---|
| `Space e` | File tree |
| `-` or `sf` | Browse the current folder |
| `;f` / `;r` | Find files / search text |
| `\\` | Open buffers |
| `;;` | Resume last search |
| `;e` | Diagnostics |
| `;s` / `;t` | Symbols / help |
| `Space H`, `Space h`, `Space 1-9` | Pin file, list pins, jump |

### Code

| Key | Action |
|---|---|
| `gd` / `gr` / `K` | Definition / references / docs |
| `;c` | Incoming calls |
| `Space c a` / `Space c r` | Code action / rename |
| `Space c f` | Format |
| `Space c s` | Symbol outline |
| `Space c p` | Preview Markdown or Mermaid |

### Git

| Key | Action |
|---|---|
| `Space g g` | Lazygit |
| `Space g v` / `g V` / `g q` | Diff view / file history / close |
| `Space g b` | Blame line |
| `Space g o` | Open in browser |
| `Space g p` / `g i` | Pull requests / issues |

### Tests and debugging

| Key | Action |
|---|---|
| `Space t r` / `t t` | Run nearest test / file |
| `Space t s` | Test summary |
| `Space d b` / `d c` | Breakpoint / start or continue |

### AI

| Key | Action |
|---|---|
| `Ctrl l` | Accept Copilot suggestion |
| `Space a c` | Claude Code |
| `Space a a` | Claimed by both Copilot Chat and Claude diff accept |

### Windows and tabs

| Key | Action |
|---|---|
| `Tab` / `Shift Tab` | Next / previous tab |
| `Space z` | Zen mode |
| `Space t h` / `t u` | Close hidden / unnamed buffers |

## Maintenance

- `:Lazy` updates plugins
- `:Mason` manages language servers
- `:checkhealth` finds missing tools
