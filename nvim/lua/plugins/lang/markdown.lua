return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "markdown",
        "latex",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ltex_plus = {
          ---@type lspconfig.settings.ltex
          settings = {
            ltex = {
              language = "en-GB",
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        markdown = { "markdownlint" },
      },
      formatters = {
        markdownlint = {
          prepend_args = { "--config", os.getenv("HOME") .. "/.config/markdownlint.yaml" },
        },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        markdown = { "markdownlint" },
      },
      linters = {
        markdownlint = {
          args = { "--stdin", "--config", os.getenv("HOME") .. "/.config/markdownlint.yaml" },
        },
      },
    },
  },
}
