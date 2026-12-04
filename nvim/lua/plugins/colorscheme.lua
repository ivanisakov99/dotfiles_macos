return {
  "rose-pine/neovim",
  name = "rose-pine",
  priority = 1000,
  ---@module "rose-pine"
  ---@type Options
  opts = {
    enable = {
      legacy_highlights = true,
      migrations = true,
    },
    styles = {
      italic = false,
    },
    -- TODO: Check rose-pine's issues for this
    highlight_groups = {
      --["@lsp.type.modifier.java"] = { fg = "@keyword" },
      ["@lsp.type.modifier"] = { fg = "@keyword" },
      ["@attribute.java"] = { fg = "@macro" },
    },
  },
  config = function(_, opts)
    require("rose-pine").setup(opts)

    vim.cmd([[colorscheme rose-pine]])
  end,
}
