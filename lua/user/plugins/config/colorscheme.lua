vim.g.gruvbox_baby_background_color = "dark"

vim.g.gruvbox_baby_transparent_mode = 1

local c = require("gruvbox-baby.colors").config()
vim.g.gruvbox_baby_highlights = {
  IncSearch = { fg = c.forest_green, bg = c.comment },
  Search = { fg = c.background, bg = c.soft_yellow },
  SnacksDashboardHeader = { fg = c.soft_yellow },
  SnacksDashboardKey = { fg = c.orange, style = "bold" },
  SnacksDashboardIcon = { fg = c.forest_green },
  SnacksDashboardDesc = { fg = c.foreground },
  SnacksDashboardTitle = { fg = c.clean_green },
  SnacksDashboardFooter = { fg = c.comment },
}

vim.cmd [[colorscheme gruvbox-baby]]
