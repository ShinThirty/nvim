require("goto-preview").setup()
vim.keymap.set("n", "gd", "<cmd>lua require('goto-preview').goto_preview_definition()<CR>", { silent = true })
vim.keymap.set("n", "q", "<cmd>lua require('goto-preview').close_all_win()<CR>", { silent = true })
