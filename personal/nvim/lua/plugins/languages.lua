return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                autoImportCompletions = true,
                diagnosticMode = "openFilesOnly",
                typeCheckingMode = "basic",
              },
            },
          },
        },
      },
    },
  },
  -- venv-selector requires fd. Disable it cleanly when fd is unavailable;
  -- basedpyright still detects conventional .venv directories automatically.
  {
    "linux-cultist/venv-selector.nvim",
    enabled = vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1,
  },
  -- stylua is a LazyVim default, but Mason cannot unpack it without the
  -- system `unzip` command. It is unrelated to the Go/Python toolchain.
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(tool)
        return tool ~= "stylua"
      end, opts.ensure_installed or {})
      return opts
    end,
  },
}
