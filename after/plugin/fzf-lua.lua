local utils = require "shinthirty.utils"
local keymap = utils.map

keymap("n", "<leader>fb", "<cmd>lua require('fzf-lua').builtin()<CR>", { silent = true })
keymap("n", "<leader>ff", "<cmd>lua require('fzf-lua').files()<CR>", { silent = true })
keymap("n", "<leader>fh", "<cmd>lua require('fzf-lua').oldfiles()<CR>", { silent = true })
keymap("n", "<leader>fg", "<cmd>lua require('fzf-lua').grep()<CR>", { silent = true })
keymap("n", "<leader>fv", "<cmd>lua require('fzf-lua').grep_visual()<CR>", { silent = true })
