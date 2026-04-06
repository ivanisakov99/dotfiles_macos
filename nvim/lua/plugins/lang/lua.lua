return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "lua",
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = function(_, opts)
          vim.list_extend(opts.ensure_installed, {
            "lua_ls",
          })
        end,
      },
    },
    opts = {
      servers = {
        lua_ls = {
          -- Pulled from https://github.com/neovim/nvim-lspconfig/blob/master/lsp/lua_ls.lua#L16-L63
          on_init = function(client)
            if client.workspace_folders then
              local path = client.workspace_folders[1].name
              if
                path ~= vim.fn.stdpath("config")
                and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
              then
                return
              end
            end

            client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
              runtime = {
                -- Tell the language server which version of Lua you're using (most
                -- likely LuaJIT in the case of Neovim)
                version = "LuaJIT",
                -- Tell the language server how to find Lua modules same way as Neovim
                -- (see `:h lua-module-load`)
                path = {
                  "lua/?.lua",
                  "lua/?/init.lua",
                },
              },
              -- Make the server aware of Neovim runtime files
              workspace = {
                checkThirdParty = false,
                library = {
                  vim.env.VIMRUNTIME,
                  -- Depending on the usage, you might want to add additional paths
                  -- here.
                  "${3rd}/luv/library",
                  "${3rd}/busted/library",
                },
                -- Or pull in all of 'runtimepath'.
                -- NOTE: this is a lot slower and will cause issues when working on
                -- your own configuration.
                -- See https://github.com/neovim/nvim-lspconfig/issues/3189
                -- library = {
                --   vim.api.nvim_get_runtime_file('', true),
                -- }
              },
            })
          end,
          settings = {
            Lua = {
              telemetry = {
                enable = false,
              },
              codeLens = {
                enable = true,
              },
              hint = {
                enable = true,
              },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = function(_, opts)
          vim.list_extend(opts.ensure_installed, {
            "stylua",
          })
        end,
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = function(_, opts)
          vim.list_extend(opts.ensure_installed, {
            "luacheck",
            "selene",
          })
        end,
      },
    },
    opts = {
      linters_by_ft = {
        lua = {
          "luacheck",
          "selene",
        },
      },
      linters = {
        luacheck = {
          prepend_args = { "--default-config", os.getenv("DOTFILES_DIR") .. "/nvim/.luacheckrc" },
        },
        selene = {
          prepend_args = { "--config", os.getenv("DOTFILES_DIR") .. "/nvim/selene.toml" },
        },
      },
    },
  },
}
