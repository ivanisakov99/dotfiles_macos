return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "groovy",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {
          ensure_installed = {
            "gradle-language-server",
          },
        },
      },
    },
    opts = {
      servers = {
        gradle_ls = {},
      },
    },
  },
}
