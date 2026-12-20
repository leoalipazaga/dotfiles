return {
  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "swift" })
    end,
  },

  -- LSP configuration
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sourcekit = {
          cmd = { "xcrun", "sourcekit-lsp" }, -- Use { "sourcekit-lsp" } on Linux
          filetypes = { "swift", "objective-c", "objective-cpp" },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("buildServer.json")(fname)
              or util.root_pattern("*.xcodeproj", "*.xcworkspace")(fname)
              or util.root_pattern("Package.swift")(fname)
              or util.find_git_ancestor(fname)
          end,
        },
      },
    },
  },
}
