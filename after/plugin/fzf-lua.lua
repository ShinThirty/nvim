local utils = require "shinthirty.utils"
local map = utils.map
local opts = { silent = true }
local fzf_lua = require "fzf-lua"

map("n", "<leader>ff", fzf_lua.files, opts)
map("n", "<leader>fp", fzf_lua.oldfiles, opts)
map("n", "<leader>fb", fzf_lua.buffers, opts)
map("n", "<leader>fgl", fzf_lua.blines, opts)
map("n", "<leader>f`", fzf_lua.marks, opts)
map("n", "<leader>f;", fzf_lua.commands, opts)
map("n", "<leader>f]", fzf_lua.btags, opts)
map("n", "<leader>f}", fzf_lua.tags, opts)
map({ "n", "i" }, "<F1>", fzf_lua.help_tags, opts)
map("c", "<C-'>", fzf_lua.command_history, opts)
map("c", "<C-;>", fzf_lua.commands, opts)
