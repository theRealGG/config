return {
  {
    "folke/snacks.nvim",
    opts = {
      scroll = { enabled = false },
      dashboard = {
        preset = {
          header = [[
            ___ ___ .__       .__                    
           /   |   \|__| _____|  |__ _____    _____  
          /    ~    \  |/  ___/  |  \\__  \  /     \ 
          \    Y    /  |\___ \|   Y  \/ __ \|  Y Y  \
           \___|_  /|__/____  >___|  (____  /__|_|  /
                 \/         \/     \/     \/      \/
	      ]],
        },
      },
    },
  },

  {
    "folke/noice.nvim",
    opts = { presets = { lsp_doc_border = true } },
  },

  -- Tab pages in the bufferline, as before
  {
    "akinsho/bufferline.nvim",
    keys = {
      { "<Tab>", "<Cmd>BufferLineCycleNext<CR>", desc = "Next tab" },
      { "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev tab" },
    },
    opts = { options = { mode = "tabs", show_buffer_close_icons = false, show_close_icon = false } },
  },

  -- Floating filename, now using Catppuccin colours
  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    config = function()
      local c = require("catppuccin.palettes").get_palette("frappe")
      require("incline").setup({
        highlight = {
          groups = {
            InclineNormal = { guibg = c.mauve, guifg = c.base },
            InclineNormalNC = { guibg = c.surface0, guifg = c.lavender },
          },
        },
        window = { margin = { vertical = 0, horizontal = 1 } },
        hide = { cursorline = true },
        render = function(props)
          local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          local icon, hl = require("mini.icons").get("file", name)
          return { { icon, group = hl }, " ", vim.bo[props.buf].modified and "[+] " or "", name }
        end,
      })
    end,
  },

  -- Short filename in the statusline
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_c[4] = {
        LazyVim.lualine.pretty_path({ length = 0, relative = "cwd", modified_hl = "MatchParen", filename_hl = "Bold" }),
      }
    end,
  },

  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    opts = { plugins = { gitsigns = true, tmux = true } },
    keys = { { "<leader>z", "<cmd>ZenMode<cr>", desc = "Zen Mode" } },
  },

  { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
}
