-- Diffview
vim.keymap.set("n", "<leader>GDo", "<cmd>DiffviewOpen<CR>", { silent = true, desc = "Diffview open" })
vim.keymap.set("n", "<leader>GDf", "<cmd>DiffviewFileHistory %<CR>", { silent = true, desc = "Diffview file history (file)" })
vim.keymap.set("n", "<leader>GDh", "<cmd>DiffviewFileHistory<CR>", { silent = true, desc = "Diffview file history (branch)" })
vim.keymap.set("n", "<leader>GDq", "<cmd>DiffviewClose<CR>", { silent = true, desc = "Diffview close" })
