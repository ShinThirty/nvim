require("substitute").setup {}

local keymap = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { noremap = true }) end

-- Substitute operator
keymap("n", "<leader>r", "<cmd>lua require('substitute').operator()<cr>")
keymap("n", "<leader>rr", "<cmd>lua require('substitute').line()<cr>")
keymap("n", "<leader>R", "<cmd>lua require('substitute').eol()<cr>")
keymap("x", "<leader>r", "<cmd>lua require('substitute').visual()<cr>")

-- Range substitute operator
keymap("n", "<leader>s", "<cmd>lua require('substitute.range').operator()<cr>")
keymap("x", "<leader>s", "<cmd>lua require('substitute.range').visual()<cr>")
keymap("n", "<leader>ss", "<cmd>lua require('substitute.range').word()<cr>")
keymap("n", "<leader>cs", "<cmd>lua require('substitute.range').operator { confirm = true }<cr>")
keymap("x", "<leader>cs", "<cmd>lua require('substitute.range').visual { confirm = true }<cr>")
keymap("n", "<leader>css", "<cmd>lua require('substitute.range').word { confirm = true }<cr>")

-- Exchange operator
keymap("n", "cx", "<cmd>lua require('substitute.exchange').operator()<cr>")
keymap("n", "cxx", "<cmd>lua require('substitute.exchange').line()<cr>")
keymap("x", "X", "<cmd>lua require('substitute.exchange').visual()<cr>")
keymap("n", "cxc", "<cmd>lua require('substitute.exchange').cancel()<cr>")
