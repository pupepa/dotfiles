return {
  -- Extensible Neovim Scrollbar
  -- https://github.com/petertriho/nvim-scrollbar
  {
    "petertriho/nvim-scrollbar",
    event = { "BufNewFile", "BufReadPre" },
    config = function()
      local colors = require("houston.palette")
      require("scrollbar").setup({
        providers = {
          gitsigns = true,
        },
        scrollbar = {
          thumb = {
            highlight = { bg = colors.fg_dim },
          },
        },
      })
    end,
    dependencies = {
      "lewis6991/gitsigns.nvim",
      "devbydaniel/houston.nvim",
    },
  },
}
