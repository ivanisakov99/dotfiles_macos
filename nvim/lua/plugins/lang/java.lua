return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "java",
        "javadoc",
        "properties",
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    dependencies = {
      {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {
          ensure_installed = {
            "java-test",
            "java-debug-adapter",
          },
        },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        java = { "checkstyle" },
      },
      linters = {
        checkstyle = {
          -- NOTE: The `config_file` option is essentially useless. `nvim-lint` uses a local function to override the
          -- `config_file` option in `args`, but because we are copying & replacing the object, when these options are
          -- configured, the copied function still points to the original object reference. Thus it will pull in the
          -- default `config_file` value, and one option is to fully override the `args` to point to a custom config.
          -- GitHub issue: https://github.com/mfussenegger/nvim-lint/issues/865
          config_file = os.getenv("HOME") .. "/.config/checkstyle/checkstyle-rules.xml",
          args = { "-f", "sarif", "-c", os.getenv("HOME") .. "/.config/checkstyle/checkstyle-rules.xml" },
        },
      },
    },
  },
}
