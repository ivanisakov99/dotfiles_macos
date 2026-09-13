local function get_keys(t)
  local keys = {}
  for key, _ in pairs(t) do
    table.insert(keys, key)
  end
  return keys
end

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  opts = {
    servers = {},
  },
  config = function(_, opts)
    vim.diagnostic.config({
      virtual_text = true,
    })

    for server, lsp_config in pairs(opts.servers) do
      vim.lsp.config(server, lsp_config)
    end

    vim.lsp.enable(get_keys(opts.servers))

    local utils = require("ivanisa.utils")
    utils.on_attach(function(client, bufnr)
      local options = { buffer = bufnr, remap = false }

      vim.keymap.set("n", "gd", function()
        vim.lsp.buf.definition()
      end, options)
      vim.keymap.set("n", "gD", function()
        vim.lsp.buf.declaration()
      end, options)
      vim.keymap.set("n", "gi", function()
        vim.lsp.buf.implementation()
      end, options)
      vim.keymap.set("n", "<leader>D", function()
        vim.lsp.buf.type_definition()
      end, options)
      vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover()
      end, options)
      vim.keymap.set("n", "<leader>vws", function()
        vim.lsp.buf.workspace_symbol()
      end, options)
      vim.keymap.set("n", "<leader>vd", function()
        vim.diagnostic.open_float()
      end, options)
      vim.keymap.set("n", "[d", function()
        vim.diagnostic.goto_next()
      end, options)
      vim.keymap.set("n", "]d", function()
        vim.diagnostic.goto_prev()
      end, options)
      vim.keymap.set("n", "<leader>vca", function()
        vim.lsp.buf.code_action()
      end, options)
      vim.keymap.set("n", "<leader>vrr", function()
        vim.lsp.buf.references()
      end, options)
      vim.keymap.set("n", "<leader>vrn", function()
        vim.lsp.buf.rename()
      end, options)
      vim.keymap.set("i", "<C-h>", function()
        vim.lsp.buf.signature_help()
      end, options)
      vim.keymap.set("n", "<leader>wa", function()
        vim.lsp.buf.add_workspace_folder()
      end, options)
      vim.keymap.set("n", "<leader>wr", function()
        vim.lsp.buf.remove_workspace_folder()
      end, options)
      vim.keymap.set("n", "<leader>wl", function()
        print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
      end, options)
    end)

    vim.api.nvim_create_user_command("LspInfo", [[checkhealth vim.lsp]], {
      desc = "Show LSP info",
    })

    vim.api.nvim_create_user_command("LspLog", function()
      local log_path = vim.fs.joinpath(vim.fn.stdpath("state"), "lsp.log")
      vim.cmd(string.format("edit %s", log_path))
    end, {
      desc = "Show LSP log",
    })

    vim.api.nvim_create_user_command("LspStop", [[lsp stop]], {
      desc = "Stop LSP",
    })

    vim.api.nvim_create_user_command("LspRestart", [[lsp restart]], {
      desc = "Restart LSP",
    })
  end,
}
