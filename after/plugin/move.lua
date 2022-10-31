local opts = { noremap = true, silent = true }
-- Normal-mode commands
vim.keymap.set("n", "mj", ":MoveLine(1)<CR>", opts)
vim.keymap.set("n", "mk", ":MoveLine(-1)<CR>", opts)
vim.keymap.set("n", "mh", ":MoveHChar(-1)<CR>", opts)
vim.keymap.set("n", "ml", ":MoveHChar(1)<CR>", opts)

-- Visual-mode commands
vim.keymap.set("v", "mj", ":MoveBlock(1)<CR>", opts)
vim.keymap.set("v", "mk", ":MoveBlock(-1)<CR>", opts)
vim.keymap.set("v", "mh", ":MoveHBlock(-1)<CR>", opts)
vim.keymap.set("v", "ml", ":MoveHBlock(1)<CR>", opts)
