-- Autocompletion: remove included files scan, add spellfile words
vim.opt.complete:remove("i")
vim.opt.complete:append("kspell")

-- Like smartcase, but for completion
vim.opt.infercase = true

-- Drop into insert mode on Backspace
vim.keymap.set("n", "<BS>", "i<BS>")

-- In Insert mode, treat paste as a separate undoable operation
vim.keymap.set("i", "<C-r>", "<C-g>u<C-r>")

-- <C-v>p/P, paste from system clipboard in insert mode
vim.keymap.set("i", "<C-v>p", "<ESC>pi")
vim.keymap.set("i", "<C-v>P", "<ESC>Pi")

-- Retain original <C-v> behavior (insert character by code)
vim.keymap.set("i", "<C-v>c", "<C-v>")

-- Insert digraph
vim.keymap.set("i", "<C-v>d", "<C-k>")
