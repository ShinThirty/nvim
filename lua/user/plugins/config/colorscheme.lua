require("gruvbox").setup {
  contrast = "hard",
  transparent_mode = true,
  overrides = {
    -- Only highlight changed text within a line, not the entire line
    DiffChange = { link = "NONE" },
  },
}

vim.cmd [[colorscheme gruvbox]]
