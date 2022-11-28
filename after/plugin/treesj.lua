local tsj = require "treesj"
local map = require("shinthirty.utils").map

tsj.setup {
  use_default_keymaps = false,
}

map("n", "<leader>gT", tsj.toggle)
map("n", "<leader>gJ", tsj.join)
map("n", "<leader>gS", tsj.split)
