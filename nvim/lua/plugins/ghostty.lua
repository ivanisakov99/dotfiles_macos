return {
  "ghostty",
  lazy = false,
  dir = "/Applications/Ghostty.app/Contents/Resources/nvim/site",
  cond = function()
    return vim.fn.has("mac") and vim.fn.executable("ghostty")
  end,
}
