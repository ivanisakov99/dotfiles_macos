return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    enabled = false,
    render_modes = { "n" },
    html = {
      enabled = false,
    },
    latex = {
      enabled = true,
      converter = "latex2text",
      highlight = "RenderMarkdownMath",
      position = "center", -- or 'above', 'below'
    },
  },
}
