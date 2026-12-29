-- bootstrap lazy.nvim, LazyVim and your plugins

if vim.fn.isdirectory("/opt/homebrew/bin") == 1 then
  vim.env.PATH = "/opt/homebrew/bin:" .. vim.env.PATH
end
require("config.lazy")
