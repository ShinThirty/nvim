vim.opt.termguicolors = true

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.hidden = true

-- Scroll padding
vim.opt.scrolloff = 2
vim.opt.sidescroll = 0
vim.opt.sidescrolloff = 3

vim.opt.breakindent = true

-- Invisible characters
vim.opt.list = true
vim.opt.listchars = { tab = "▸ ", space = "⋅", extends = ">", precedes = "<", nbsp = "+", trail = "▫" }
vim.opt.showbreak = "↪"
vim.opt.linebreak = true

vim.opt.cursorline = true

local aug_ui = vim.api.nvim_create_augroup("aug_ui", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
  group = aug_ui,
  callback = function() vim.opt_local.cursorline = false end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
  group = aug_ui,
  callback = function() vim.opt_local.cursorline = true end,
})

vim.opt.modelines = 0
vim.opt.startofline = false
vim.opt.display = "lastline"
vim.opt.updatetime = 100
vim.opt.shortmess:append("Ic")
vim.opt.conceallevel = 2

vim.opt.errorbells = false
vim.opt.visualbell = true

vim.opt.redrawtime = 600
vim.opt.lazyredraw = true
vim.opt.synmaxcol = 300
