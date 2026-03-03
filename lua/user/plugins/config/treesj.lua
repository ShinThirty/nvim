local tsj = require "treesj"

tsj.setup {
  use_default_keymaps = false,
}

vim.keymap.set("n", "<leader>j", tsj.toggle)
vim.keymap.set("n", "<leader>jj", tsj.join)
vim.keymap.set("n", "<leader>js", tsj.split)
