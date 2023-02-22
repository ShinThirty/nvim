local opts = { silent = true }

vim.keymap.set("n", "<leader>toq", "<cmd>TodoQuickFix<CR>", opts)
vim.keymap.set("n", "<leader>tol", "<cmd>TodoLocList<CR>", opts)

require("todo-comments").setup()
