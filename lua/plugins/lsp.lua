return {
  {
    "williamboman/mason.nvim",
    config = true,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
  },

  -- Add the main completion plugin
  {
    "hrsh7th/nvim-cmp",
  },

  {
    "neovim/nvim-lspconfig",
    -- FIXED: Changed "cmp-nvim-lsp" to the full GitHub path "hrsh7th/cmp-nvim-lsp"
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local lspconfig = require("lspconfig")

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      require("mason-lspconfig").setup({
        ensure_installed = {
          "ts_ls",
          "pyright",
          "clangd",
        },
      })

      lspconfig.ts_ls.setup({
        capabilities = capabilities,
      })

      lspconfig.pyright.setup({
        capabilities = capabilities,
      })

      lspconfig.clangd.setup({
        capabilities = capabilities,
      })
    end,
  },
}
