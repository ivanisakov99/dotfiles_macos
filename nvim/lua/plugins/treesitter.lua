local utils = require("ivanisa.util.treesitter")

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    opts_extend = { "ensure_installed" },
    lazy = false,
    opts = {
      ensure_installed = {
        "query",
      },
    },
    config = function(_, opts)
      local TS = require("nvim-treesitter")

      -- NOTE: On bootstrap and first open, ../site directory is missing from rtp, so explicitly inject it here
      -- https://github.com/folke/lazy.nvim/issues/2153
      local ts_install_dir = vim.fn.stdpath("data") .. "/site"
      local found = false
      for _, v in ipairs(vim.api.nvim_get_runtime_file("", true)) do
        if v == ts_install_dir then
          found = true
        end
      end
      if not found then
        vim.opt.rtp:append(ts_install_dir)
      end

      utils.get_installed(true)
      local langs_to_install = vim.tbl_filter(function(lang)
        return not utils.is_installed(lang)
      end, opts.ensure_installed)

      if #langs_to_install > 0 then
        TS.install(langs_to_install, { summary = true }):await(function()
          utils.get_installed(true)
        end)
      end

      local function start(bufnr, lang)
        local ok, err = pcall(vim.treesitter.start, bufnr, lang)
        if not ok then
          vim.notify(err, vim.log.levels.ERROR)
          return
        end

        if utils.supports_query(lang, "indents") then
          utils.set_option("indentexpr", "v:lua.require'nvim-treesitter'.indentexpr()")
        end

        --if utils.set_option("foldmethod", "expr") then
        --  utils.set_option("foldexpr", "v:lua.vim.treesitter.foldexpr()")
        --end
      end

      local augroup = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = augroup,
        callback = function(event)
          local ft, lang = event.match, vim.treesitter.language.get_lang(event.match)
          if not utils.available(ft) then
            return
          end

          if not utils.is_installed(lang) then
            TS.install(lang):await(function()
              if not vim.api.nvim_buf_is_loaded(event.buf) then
                return
              end
              utils.get_installed(true)
              start(event.buf, lang)
            end)
          else
            start(event.buf, lang)
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
  },
}
