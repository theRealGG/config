-- Only add parsers; LazyVim's own setup installs them and enables highlighting.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "astro", "cmake", "cpp", "css", "fish", "gitignore", "go",
        "graphql", "http", "java", "php", "rust", "scss", "svelte", "sql", "tsx",
      },
    },
    init = function()
      vim.treesitter.language.register("markdown", "mdx")
    end,
  },
}
