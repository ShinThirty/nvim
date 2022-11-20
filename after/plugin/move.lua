local map = require("shinthirty.utils").map
local opts = { noremap = true, silent = true }
-- Normal-mode commands
map("n", "<A-DOWN>", [[:MoveLine(1)<CR>]], opts)
map("n", "<A-UP>", [[:MoveLine(-1)<CR>]], opts)
map("n", "<A-LEFT>", [[:MoveHChar(-1)<CR>]], opts)
map("n", "<A-RIGHT>", [[:MoveHChar(1)<CR>]], opts)

-- Visual-mode commands
map("v", "<A-DOWN>", [[:MoveBlock(1)<CR>]], opts)
map("v", "<A-UP>", [[:MoveBlock(-1)<CR>]], opts)
map("v", "<A-LEFT>", [[:MoveHBlock(-1)<CR>]], opts)
map("v", "<A-RIGHT>", [[:MoveHBlock(1)<CR>]], opts)
