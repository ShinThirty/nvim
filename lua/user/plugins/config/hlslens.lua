local map = vim.keymap.set
local kopts = { silent = true }

-- n/N navigation with hlslens
map("n", "n", [[<Cmd>execute('normal! ' . v:count1 . 'n')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)
map("n", "N", [[<Cmd>execute('normal! ' . v:count1 . 'N')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)

-- Use built-in Vim search with hlslens (removed vim-asterisk dependency)
map({ "n", "x" }, "*", [[*<Cmd>lua require('hlslens').start()<CR>]], kopts)
map({ "n", "x" }, "#", [[#<Cmd>lua require('hlslens').start()<CR>]], kopts)
map({ "n", "x" }, "g*", [[g*<Cmd>lua require('hlslens').start()<CR>]], kopts)
map({ "n", "x" }, "g#", [[g#<Cmd>lua require('hlslens').start()<CR>]], kopts)

require("hlslens").setup()
