return {
  -- [ and ] navigation
  {
    "nvim-mini/mini.bracketed",
    event = "BufReadPost",
    opts = {
      file = { suffix = "" },
      window = { suffix = "" },
      quickfix = { suffix = "" },
      yank = { suffix = "" },
      treesitter = { suffix = "n" },
    },
  },

  {
    "zbirenbaum/copilot.lua",
    opts = {
      server = {
        type = "binary",
        custom_server_filepath = "copilot-language-server",
      },
      suggestion = {
        auto_trigger = true,
        keymap = {
          accept = "<C-l>",
          accept_word = "<M-l>",
          accept_line = "<M-S-l>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      filetypes = { markdown = true, help = true },
    },
  },

  {
    "saghen/blink.cmp",
    opts = {
      completion = { menu = { winblend = vim.o.pumblend } },
      signature = { window = { winblend = vim.o.pumblend } },
    },
  },
}
