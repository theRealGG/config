-- Mermaid: highlighting everywhere, preview for .mmd / .mermaid files.
-- Mermaid blocks in Markdown preview in the browser with <leader>cp.
vim.filetype.add({ extension = { mmd = "mermaid", mermaid = "mermaid" } })

local function preview(buf)
  if vim.fn.executable("mmdc") == 0 then
    return vim.notify("mmdc not found: brew install mermaid-cli", vim.log.levels.ERROR)
  end
  vim.cmd("silent update")
  local out = vim.fn.tempname() .. ".svg"
  vim.system({ "mmdc", "-i", vim.api.nvim_buf_get_name(buf), "-o", out }, { text = true }, function(res)
    vim.schedule(function()
      if res.code ~= 0 then
        return vim.notify(res.stderr, vim.log.levels.ERROR, { title = "Mermaid" })
      end
      vim.ui.open(out)
    end)
  end)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_mermaid", { clear = true }),
  pattern = "mermaid",
  callback = function(ev)
    vim.keymap.set("n", "<leader>cp", function()
      preview(ev.buf)
    end, { buffer = ev.buf, desc = "Mermaid preview" })
  end,
})

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "mermaid" } },
  },
}
