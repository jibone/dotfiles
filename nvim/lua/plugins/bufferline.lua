return {
  "akinsho/bufferline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  version = "*",
  opts = {
    options = {
      mode = "tabs",
      separator_style = "slope",
    },
  },
  config = function(_, opts)
    -- Use Catppuccin's bufferline component so tabs follow the retuned palette
    opts.highlights = require("catppuccin.special.bufferline").get_theme()
    require("bufferline").setup(opts)
  end,
}
