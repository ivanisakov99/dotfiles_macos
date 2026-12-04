return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "kotlin",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = {
          ---@type lspconfig.settings.kotlin_language_server
          settings = {
            kotlin = {},
          },
        },
      },
    },
  },
}
