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
    opts = {
      servers = {
        jsonls = {
          ---@type lspconfig.settings.jsonls
          settings = {},
        },
        jqls = {},
      },
    },
  },
}
