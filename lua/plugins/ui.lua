return {
  {
    "folke/tokyonight.nvim",
    config = function()
      vim.cmd("colorscheme tokyonight-night")
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-tree").setup()
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    config = true,
  },

  {
    "lewis6991/gitsigns.nvim",
    config = true,
  },

  {
    "folke/trouble.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = true,
  },

  {
    "akinsho/toggleterm.nvim",
    config = true,
  },
}
