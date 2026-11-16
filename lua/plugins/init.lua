return {
  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', -- Descomenta esto para formatear al guardar
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

}
