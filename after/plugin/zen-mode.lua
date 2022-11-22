local map = vim.keymap.set
map("n", "<leader><leader>z", "<cmd>ZenMode<CR>", { silent = true })

require("zen-mode").setup()
