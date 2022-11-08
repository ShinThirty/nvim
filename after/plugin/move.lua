local map = require("shinthirty.utils").map
local opts = { noremap = true, silent = true }
-- Normal-mode commands
map("n", "mj", ":MoveLine(1)<CR>", opts)
map("n", "mk", ":MoveLine(-1)<CR>", opts)
map("n", "mh", ":MoveHChar(-1)<CR>", opts)
map("n", "ml", ":MoveHChar(1)<CR>", opts)

-- Visual-mode commands
map("v", "mj", ":MoveBlock(1)<CR>", opts)
map("v", "mk", ":MoveBlock(-1)<CR>", opts)
map("v", "mh", ":MoveHBlock(-1)<CR>", opts)
map("v", "ml", ":MoveHBlock(1)<CR>", opts)
