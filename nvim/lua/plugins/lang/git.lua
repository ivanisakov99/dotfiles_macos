return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "git_config",
        "gitcommit",
        "git_rebase",
        "gitignore",
        "gitattributes",
      },
    },
  },
  {
    "saghen/blink.cmp",
    dependencies = {
      "Kaiser-Yang/blink-cmp-git",
    },
    ---@module "blink-cmp"
    ---@type blink.cmp.Config
    opts = {
      sources = {
        providers = {
          git = {
            enabled = true,
            module = "blink-cmp-git",
            name = "Git",
            ---@module "blink-cmp-git"
            ---@type blink-cmp-git.Options
            opts = {
              -- options for the blink-cmp-git
            },
          },
        },

        per_filetype = {
          gitcommit = {
            inherit_defaults = true,
            "git",
          },
        },
      },
    },

    opts_extend = {
      "sources.per_filetype.gitcommit",
    },
  },
}
