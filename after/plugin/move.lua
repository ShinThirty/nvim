local map = require("shinthirty.utils").map
local opts = { noremap = true, silent = true }
-- Normal-mode commands
map("n", "<leader>mj", [[:MoveLine(1)<CR>]], opts)
map("n", "<leader>mk", [[:MoveLine(-1)<CR>]], opts)
map("n", "<leader>mh", [[:MoveHChar(-1)<CR>]], opts)
map("n", "<leader>ml", [[:MoveHChar(1)<CR>]], opts)

-- Visual-mode commands
map("v", "<leader>mj", [[:MoveBlock(1)<CR>]], opts)
map("v", "<leader>mk", [[:MoveBlock(-1)<CR>]], opts)
map("v", "<leader>mh", [[:MoveHBlock(-1)<CR>]], opts)
map("v", "<leader>ml", [[:MoveHBlock(1)<CR>]], opts)
