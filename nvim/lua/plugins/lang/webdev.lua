return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "javascript",

        "typescript",
        "tsx",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- NOTE: Look into switching to `tsgo` if `vtsls` gets sluggish on projects.
      servers = {
        ---@type vim.lsp.Config
        vtsls = {
          ---@type lspconfig.settings.vtsls
          settings = {},
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        typescriptreact = { "prettierd" },
      },
    },
  },
}
