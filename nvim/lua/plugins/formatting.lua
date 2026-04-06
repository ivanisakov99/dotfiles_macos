return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    formatters_by_ft = {},
    formatters = {},
  },
  config = function(_, opts)
    require("conform").setup(opts)

    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      require("conform").format({
        lsp_format = "fallback",
        async = false,
      })
    end, { desc = "Format file or range (in visual mode)" })
  end,
}
