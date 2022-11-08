local map = require("shinthirty.utils").map
local opts = { silent = true }

map("n", "gd", "<cmd>lua require('goto-preview').goto_preview_definition()<CR>", opts)
map("n", "q", "<cmd>lua require('goto-preview').close_all_win()<CR>", opts)

require("goto-preview").setup()
