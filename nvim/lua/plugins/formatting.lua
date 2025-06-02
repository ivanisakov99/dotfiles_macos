return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        nix = { "nixfmt" },
      },
      format_on_save = {
        lsp_fallback = true,
        async = false,
      },
    })

    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      require("conform").format({
        lsp_fallback = true,
        async = false,
      })
    end, { desc = "Format file or range (in visual mode)" })
  end,
}
