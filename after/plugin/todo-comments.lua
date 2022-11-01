require("todo-comments").setup()
vim.keymap.set("n", "<leader>tq", "<cmd>TodoQuickFix<CR>", { silent = true })
vim.keymap.set("n", "<leader>tl", "<cmd>TodoLocList<CR>", { silent = true })
