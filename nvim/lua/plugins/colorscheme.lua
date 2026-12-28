return {
  "catppuccin/nvim",
  lazy = false,
  name = "catppuccin",
  priority = 1000,

  config = function()
    require("catppuccin").setup({
      flavour = "mocha",
      transparent_background = false,

      -- Cybrpnk retune: match the active Herdr cybrpnk theme so Neovim
      -- blends into the warm brown-black pane instead of Ghostty's
      -- Catppuccin canvas.
      color_overrides = {
        mocha = {
          base = "#130e07",
          mantle = "#1e170d",
          crust = "#090703",
          surface0 = "#251d12",
          surface1 = "#2c2317",
          surface2 = "#3a3023",
          overlay0 = "#656b5b",
          overlay1 = "#8a7d6b",
          overlay2 = "#a89a84",
          text = "#e7d5b9",
          subtext1 = "#cdbb9f",
          subtext0 = "#b5a58c",
          rosewater = "#ffe0a2",
          flamingo = "#cdbb9f",
          pink = "#b7a4b7",
          maroon = "#c25247",
          red = "#f37565",
          peach = "#e0a05f",
          yellow = "#f2c27e",
          green = "#7fad75",
          teal = "#4fc292",
          sky = "#5aa5aa",
          sapphire = "#3a7f84",
          blue = "#4fc292",
          lavender = "#b7a4b7",
          mauve = "#f37565",
        },
      },

      highlight_overrides = {
        mocha = function(c)
          return {
            -- types read as muted violet instead of amber
            Type = { fg = c.lavender },
            StorageClass = { fg = c.lavender },
            Structure = { fg = c.lavender },
            Typedef = { fg = c.lavender },
            ["@type"] = { fg = c.lavender },
            ["@type.builtin"] = { fg = c.lavender },
            ["@type.qualifier"] = { fg = c.lavender },
            ["@attribute"] = { fg = c.lavender },

            -- grungy muted comments
            Comment = { fg = c.overlay1, italic = true },
            ["@comment"] = { fg = c.overlay1, italic = true },

            -- rust cursor line, dimmer gutter
            LineNr = { fg = c.overlay0 },
            CursorLineNr = { fg = c.mauve, bold = true },

            -- rust/amber search highlights
            Search = { fg = c.base, bg = c.peach, bold = true },
            IncSearch = { fg = c.crust, bg = c.mauve, bold = true },
            CurSearch = { fg = c.crust, bg = c.mauve, bold = true },
            MatchParen = { fg = c.pink, bold = true },

            -- keep nvim splits in the theme's border range
            WinSeparator = { fg = c.surface1 },

            Keyword = { fg = c.mauve, bold = true },
            ["@keyword"] = { fg = c.mauve, bold = true },
          }
        end,
      },
    })

    -- Startup colorscheme lives in blood-theme.lua; keep Catppuccin available
    -- so it can still be selected from the theme picker.
    vim.api.nvim_create_user_command("Theme", function()
      vim.ui.select({ "blood", "hemo", "catppuccin-mocha" }, {
        prompt = "Colorscheme",
      }, function(choice)
        if choice then
          vim.cmd.colorscheme(choice)
        end
      end)
    end, { desc = "Select colorscheme" })

    vim.keymap.set("n", "<leader>ct", "<cmd>Theme<cr>", { desc = "Select colorscheme" })
  end,
}
