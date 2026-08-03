return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local theme = require("lualine.themes.auto")
      for _, mode in pairs(theme) do
        if type(mode) == "table" then
          for _, section in pairs(mode) do
            if type(section) == "table" then
              section.bg = "none"
            end
          end
        end
      end
      opts.options.theme = theme
    end,
  },
}
