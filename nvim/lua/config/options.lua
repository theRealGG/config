-- Loaded before lazy.nvim startup. LazyVim defaults are already sensible.

-- Language servers
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"
vim.g.lazyvim_ts_lsp = "vtsls" -- "tsc" is the faster TypeScript 7 server

-- Completion via blink.cmp, picker via snacks
vim.g.lazyvim_picker = "snacks"

-- Only run Prettier in projects that have a Prettier config
vim.g.lazyvim_prettier_needs_config = true

-- Project root: LSP workspace first, then repo/module markers (good for monorepos)
vim.g.root_spec = { "lsp", { ".git", "go.work", "Cargo.toml", "pyproject.toml", "package.json" }, "cwd" }

vim.opt.relativenumber = true
vim.opt.scrolloff = 8

-- Carried over from your old config
vim.opt.relativenumber = false
vim.opt.scrolloff = 10
vim.opt.wrap = false
vim.opt.mouse = ""
vim.opt.title = true
vim.opt.inccommand = "split"
vim.opt.splitkeep = "cursor"
vim.opt.formatoptions:append({ "r" })
if vim.fn.executable("fish") == 1 then
  vim.opt.shell = "fish"
end

-- Keep Copilot as inline ghost text so <C-l> / <M-l> work
vim.g.ai_cmp = false

vim.filetype.add({ extension = { mdx = "mdx" }, filename = { Podfile = "ruby" } })
