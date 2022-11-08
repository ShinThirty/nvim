local map = vim.keymap.set
map("n", "<leader>z", "<cmd>ZenMode<CR>", { silent = true })

require("zen-mode").setup()
