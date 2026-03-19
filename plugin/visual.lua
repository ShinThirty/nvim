vim.opt.virtualedit:append("block")

-- Apply '.' repeat command for each selected line in visual mode
vim.keymap.set("v", ".", ":normal .<CR>")
