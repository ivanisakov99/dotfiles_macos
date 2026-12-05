return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "hcl",
        "terraform",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ---@type vim.lsp.Config
        terraformls = {
          ---@type lspconfig.settings.terraformls
          settings = {
            terraform = {},
          },
        },
      },
    },
  },
}
