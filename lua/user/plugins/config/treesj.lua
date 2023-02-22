local tsj = require "treesj"

tsj.setup {
  use_default_keymaps = false,
}

vim.keymap.set("n", "<leader>gT", tsj.toggle)
vim.keymap.set("n", "<leader>gJ", tsj.join)
vim.keymap.set("n", "<leader>gS", tsj.split)
