-- LazyVim's default keymaps are loaded automatically; these are additions.
local map = vim.keymap.set

map("n", "-", function()
  require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
end, { desc = "File browser (current file's dir)" })

-- Your old Telescope keys, now backed by the snacks picker
map("n", ";f", function() Snacks.picker.files({ hidden = true }) end, { desc = "Find files" })
map("n", ";r", function() Snacks.picker.grep({ hidden = true }) end, { desc = "Live grep" })
map("n", "\\\\", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", ";t", function() Snacks.picker.help() end, { desc = "Help tags" })
map("n", ";;", function() Snacks.picker.resume() end, { desc = "Resume picker" })
map("n", ";e", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
map("n", ";s", function() Snacks.picker.treesitter() end, { desc = "Treesitter symbols" })
map("n", ";c", function() Snacks.picker.lsp_incoming_calls() end, { desc = "Incoming calls" })
map("n", "sf", function()
  require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
end, { desc = "File browser (current file's dir)" })
map("n", "<leader>fP", function()
  Snacks.picker.files({ cwd = require("lazy.core.config").options.root })
end, { desc = "Find plugin file" })
map("n", "<leader>go", function() Snacks.gitbrowse() end, { desc = "Git browse (open)" })
