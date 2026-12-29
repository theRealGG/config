-- Tuning for medium to large projects
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Inlay hints are noisy in large files; toggle with <leader>uh
      inlay_hints = { enabled = false },
      servers = {
        cssls = {},
        html = {},
        yamlls = { settings = { yaml = { keyOrdering = false } } },
        lua_ls = {
          settings = {
            Lua = {
              completion = { callSnippet = "Both", workspaceWord = true },
              diagnostics = { disable = { "incomplete-signature-doc", "trailing-space" } },
            },
          },
        },
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "standard",
                diagnosticMode = "openFilesOnly",
                autoImportCompletions = true,
              },
            },
          },
        },
        vtsls = {
          settings = {
            typescript = {
              tsserver = { maxTsServerMemory = 8192 },
              preferences = { importModuleSpecifier = "non-relative" },
            },
          },
        },
      },
    },
  },
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            -- Separate target dir: the LSP no longer blocks `cargo run`/`test`
            cargo = { targetDir = true },
            check = { command = "clippy" },
          },
        },
      },
    },
  },
}
