local utils = require "shinthirty.utils"
local map = utils.map
local opts = { silent = true }

map("n", "<leader>fb", "<cmd>lua require('fzf-lua').builtin()<CR>", opts)
map("n", "<leader>ff", "<cmd>lua require('fzf-lua').files()<CR>", opts)
map("n", "<leader>fh", "<cmd>lua require('fzf-lua').oldfiles()<CR>", opts)
map("n", "<leader>fg", "<cmd>lua require('fzf-lua').grep()<CR>", opts)
map("n", "<leader>fv", "<cmd>lua require('fzf-lua').grep_visual()<CR>", opts)
