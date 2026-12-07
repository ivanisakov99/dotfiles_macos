return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "helm",
      },
    },
  },
  {
    "qvalentin/helm-ls.nvim",
    ft = "helm",
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ---@type vim.lsp.Config
        helm_ls = {
          settings = {
            ["helm-ls"] = {
              yamlls = {
                path = "yaml-language-server",
              },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        helmfmt = {
          command = "helmfmt",
          args = { "--files", "$FILENAME", "--stdout" },
        },
      },
      formatters_by_ft = {
        helm = { "helmfmt" },
      },
    },
  },
}
