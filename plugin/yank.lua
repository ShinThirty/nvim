vim.opt.clipboard = "unnamed,unnamedplus"

-- Normalize Y to yank till end of line
vim.keymap.set("n", "Y", "y$")
