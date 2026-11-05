require("gruvbox").setup {
  contrast = "hard",
  transparent_mode = true,
  overrides = {
    -- Only highlight changed text within a line, not the entire line
    DiffChange = { link = "NONE" },
    -- CodeDiff's selected file and commit; its default, Visual, hides the gray paths and dates
    CodeDiffExplorerSelected = { link = "CursorLine" },
  },
}

vim.cmd [[colorscheme gruvbox]]
