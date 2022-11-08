local map = require("shinthirty.utils").map
local opts = { silent = true }

map("n", "<leader>tq", "<cmd>TodoQuickFix<CR>", opts)
map("n", "<leader>tl", "<cmd>TodoLocList<CR>", opts)

require("todo-comments").setup()
