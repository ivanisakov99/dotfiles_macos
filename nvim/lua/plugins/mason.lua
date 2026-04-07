return {
  { "williamboman/mason.nvim", opts = {} },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      automatic_enable = false,
      ensure_installed = {},
      handlers = {},
    },
    opts_extend = { "ensure_installed" },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = {} },
    opts_extend = { "ensure_installed" },
    config = function(_, opts)
      require("mason-tool-installer").setup(opts)
    end,
  },
}
