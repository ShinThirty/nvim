local utils = require "shinthirty.utils"
local map = utils.map
local opts = { silent = true }

map("n", "<leader>ff", "<cmd>lua require('fzf-lua').files()<CR>", opts)
map("n", "<leader>fp", "<cmd>lua require('fzf-lua').oldfiles()<CR>", opts)
map("n", "<leader>fb", "<cmd>lua require('fzf-lua').buffers()<CR>", opts)
map("n", "<leader>fgl", "<cmd>lua require('fzf-lua').blines()<CR>", opts)
map("n", "<leader>f`", "<cmd>lua require('fzf-lua').marks()<CR>", opts)
map("n", "<leader>f;", "<cmd>lua require('fzf-lua').commands()<CR>", opts)
map("n", "<leader>f]", "<cmd>lua require('fzf-lua').btags()<CR>", opts)
map("n", "<leader>f}", "<cmd>lua require('fzf-lua').tags()<CR>", opts)
map("n", "<F1>", "<cmd>lua require('fzf-lua').help_tags()<CR>", opts)
map("i", "<F1>", "<ESC><cmd>lua require('fzf-lua').help_tags()<CR>", opts)
map("c", "<C-'>", "<ESC><cmd>lua require('fzf-lua').command_history()<CR>", opts)
map("c", "<C-;>", "<C-u><cmd>lua require('fzf-lua').commands()<CR>", opts)
