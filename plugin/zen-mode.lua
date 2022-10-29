require("zen-mode").setup()

local keymap = vim.keymap.set
keymap("n", "<leader>z", "<cmd>ZenMode<CR>", { silent = true })
