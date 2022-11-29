vim.g.gruvbox_baby_background_color = "dark"

local c = require("gruvbox-baby.colors").config()
vim.g.gruvbox_baby_highlights = {
  IncSearch = { fg = c.forest_green, bg = c.comment },
  Search = { fg = c.background, bg = c.soft_yellow },
}

vim.cmd [[colorscheme gruvbox-baby]]
