local map = require("shinthirty.utils").map
local opts = { silent = true }

map("n", "<leader>toq", "<cmd>TodoQuickFix<CR>", opts)
map("n", "<leader>tol", "<cmd>TodoLocList<CR>", opts)

require("todo-comments").setup()
