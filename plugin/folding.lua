vim.opt.foldenable = true
vim.opt.foldlevelstart = 99
vim.opt.foldlevel = 99
vim.opt.foldcolumn = "1"
vim.opt.foldmethod = "manual"

vim.opt.foldopen:remove("block")
vim.opt.foldopen:remove("hor")

-- Navigate to next/prev opened fold
local function next_opened_fold(dir)
  local view = vim.fn.winsaveview()
  local l0 = 0
  local l = view.lnum
  local open = false
  while l ~= l0 and not open do
    vim.cmd("normal! z" .. dir)
    l0 = l
    l = vim.fn.line(".")
    open = vim.fn.foldclosed(l) < 0
  end
  if not open then
    vim.fn.winrestview(view)
  end
end

vim.keymap.set("n", "zJ", function() next_opened_fold("j") end, { silent = true })
vim.keymap.set("n", "zK", function() next_opened_fold("k") end, { silent = true })

-- Close all folds except the one under cursor, and center
vim.keymap.set("n", "<leader>z", "zMzvzz", { silent = true })

-- Toggle folding
vim.keymap.set("n", "<leader>tz", "<cmd>setlocal foldenable!<CR>", { silent = true })
