local navic = require "nvim-navic"

require("lualine").setup {
  tabline = {
    lualine_a = { "buffers" },
    lualine_b = {},
    lualine_c = {
      {
        function() return navic.get_location() end,
        cond = function() return navic.is_available() end,
      },
    },
    lualine_x = {},
    lualine_y = {},
    lualine_z = { "tabs" },
  },
  extensions = {
    "fugitive",
    "fzf",
    "lazy",
    "oil",
    "quickfix",
    "symbols-outline",
    "toggleterm",
  },
}
