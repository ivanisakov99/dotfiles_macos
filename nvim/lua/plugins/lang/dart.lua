return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "dart",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = {
          ---@type lspconfig.settings.dartls
          settings = {
            dart = {},
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        dart = { "dart_format" },
      },
    },
  },
}
