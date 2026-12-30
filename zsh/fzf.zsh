# fzf: fuzzy finder for zsh. Source this from .zshrc.
#   Ctrl-R  history    Ctrl-T  files    Alt-C  change directory    **<Tab>  completion
(( $+commands[fzf] )) || return 0

if (( $+commands[fd] )); then
  # Folders that never show up in fzf. Add or remove names here.
  _fzf_excludes=(
    .git .DS_Store
    node_modules .npm .pnpm-store .next dist build    # JavaScript
    .cargo .rustup target                             # Rust
    .venv venv __pycache__ site-packages .mypy_cache .pytest_cache .ruff_cache  # Python
    .m2 .gradle                                       # Java
    go/pkg                                            # Go module cache
    Library .Trash .cache                             # macOS and caches
  )
  _fzf_fd="fd --hidden --follow ${(j: :)${(@)_fzf_excludes/#/--exclude }}"

  export FZF_DEFAULT_COMMAND="$_fzf_fd --type f"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="$_fzf_fd --type d"

  # Same filter for **<Tab>
  _fzf_compgen_path() { eval "$_fzf_fd . ${(q)1}" }
  _fzf_compgen_dir()  { eval "$_fzf_fd --type d . ${(q)1}" }
fi

# Catppuccin Frappe
export FZF_DEFAULT_OPTS=" \
--height=60% --layout=reverse --border \
--color=bg+:#414559,spinner:#F2D5CF,hl:#E78284 \
--color=fg:#C6D0F5,header:#E78284,info:#CA9EE6,pointer:#F2D5CF \
--color=marker:#BABBF1,fg+:#C6D0F5,prompt:#CA9EE6,hl+:#E78284"

if (( $+commands[bat] )); then
  export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
fi
if (( $+commands[eza] )); then
  export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {}'"
fi

# Key bindings and completion (fzf 0.48+)
source <(fzf --zsh)
