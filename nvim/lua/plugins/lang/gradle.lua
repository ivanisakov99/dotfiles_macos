return {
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
