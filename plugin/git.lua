-- CodeDiff (q closes it)
vim.keymap.set("n", "<leader>GDo", "<cmd>CodeDiff<CR>", { silent = true, desc = "CodeDiff open" })
vim.keymap.set("n", "<leader>GDf", "<cmd>CodeDiff history %<CR>", { silent = true, desc = "CodeDiff history (file)" })
vim.keymap.set("n", "<leader>GDh", "<cmd>CodeDiff history<CR>", { silent = true, desc = "CodeDiff history (branch)" })
