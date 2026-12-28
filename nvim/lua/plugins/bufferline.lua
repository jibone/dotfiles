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
    -- Re-evaluated by bufferline on every ColorScheme event. Use Catppuccin's
    -- bufferline component for Catppuccin; otherwise fall back to bufferline's
    -- default highlight derivation, which reads the active colorscheme.
    opts.highlights = function(defaults)
      local name = vim.g.colors_name or ""
      if name:match("^catppuccin") then
        -- get_theme() returns a function that computes the highlight table.
        return require("catppuccin.special.bufferline").get_theme()()
      end
      return defaults.highlights
    end
    require("bufferline").setup(opts)
  end,
}
