return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "json",
        "json5",
        "jsonc",
        "jq",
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
            "jsonls",
            "jqls",
          },
        },
      },
    },
    opts = {
      servers = {
        jsonls = {},
        jqls = {},
      },
    },
  },
}
