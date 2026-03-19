vim.opt.confirm = true
vim.opt.shellpipe = "&>"
vim.opt.wildmode = "longest,list,full"
vim.opt.wildignore:append { ".hg", ".git", ".svn", "*.swp", "*.bak", "*.pyc", "*.class", "log/**", "node_modules/**", "target/**", "tmp/**", "*.rbc" }

-- Expand '%%' and '##' for current/alternate files in command line
vim.keymap.set("c", "%%", function() return vim.fn.fnameescape(vim.fn.expand("%")) end, { expr = true })
vim.keymap.set("c", "##", function() return vim.fn.fnameescape(vim.fn.expand("#")) end, { expr = true })
