return {
  -- File tree and pickers: show dotfiles, hide heavy build folders
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
            exclude = { ".git", "node_modules", "target", "__pycache__", ".venv" },
          },
          files = {
            hidden = true,
            exclude = { ".git", "node_modules", "target", "__pycache__", ".venv" },
          },
        },
      },
    },
  },

  -- Keep the current function/class visible at the top
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    opts = { max_lines = 3 },
  },

  { "folke/flash.nvim", enabled = false },

  {
    "brenoprata10/nvim-highlight-colors",
    event = "BufReadPre",
    opts = { render = "background", enable_tailwind = true, enable_var_usage = true, enable_ansi = true },
  },

  {
    "kazhala/close-buffers.nvim",
    keys = {
      { "<leader>th", function() require("close_buffers").delete({ type = "hidden" }) end, desc = "Close hidden buffers" },
      { "<leader>tu", function() require("close_buffers").delete({ type = "nameless" }) end, desc = "Close nameless buffers" },
    },
  },
}
