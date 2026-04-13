return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "go",
        "gomod",
        "gosum",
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
            "gopls",
          },
        },
      },
    },
    opts = {
      servers = {
        gopls = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {
          ensure_installed = {
            "gofumpt",
          },
        },
      },
    },
    opts = {
      formatters_by_ft = {
        go = { "gofumpt" },
      },
    },
  },
}
