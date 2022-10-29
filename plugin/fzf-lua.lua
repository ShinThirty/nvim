local keymap = vim.keymap.set

keymap("n", "<leader>fb", "<cmd>lua require('fzf-lua').buffers()<CR>", { silent = true })
keymap("n", "<leader>ff", "<cmd>lua require('fzf-lua').files()<CR>", { silent = true })
keymap("n", "<leader>fo", "<cmd>lua require('fzf-lua').oldfiles()<CR>", { silent = true })
keymap("n", "<leader>fg", "<cmd>lua require('fzf-lua').grep()<CR>", { silent = true })
keymap("n", "<leader>fv", "<cmd>lua require('fzf-lua').grep_visual()<CR>", { silent = true })
keymap("n", "<leader>ft", "<cmd>lua require('fzf-lua').tags_grep()<CR>", { silent = true })
