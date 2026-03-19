-- Navigate between windows
vim.keymap.set("n", "<C-h>", "<cmd>wincmd h<CR>", { silent = true })
vim.keymap.set("n", "<C-j>", "<cmd>wincmd j<CR>", { silent = true })
vim.keymap.set("n", "<C-k>", "<cmd>wincmd k<CR>", { silent = true })
vim.keymap.set("n", "<C-l>", "<cmd>wincmd l<CR>", { silent = true })
vim.keymap.set("i", "<C-h>", "<C-\\><C-N><C-w>h")
vim.keymap.set("i", "<C-j>", "<C-\\><C-N><C-w>j")
vim.keymap.set("i", "<C-k>", "<C-\\><C-N><C-w>k")
vim.keymap.set("i", "<C-l>", "<C-\\><C-N><C-w>l")
vim.keymap.set("t", "<C-h>", "<C-\\><C-N><C-w>h")
vim.keymap.set("t", "<C-j>", "<C-\\><C-N><C-w>j")
vim.keymap.set("t", "<C-k>", "<C-\\><C-N><C-w>k")
vim.keymap.set("t", "<C-l>", "<C-\\><C-N><C-w>l")

-- Use <Bslash> instead of <C-w>
vim.keymap.set("n", "<Bslash>", "<C-w>")

-- Maximize split (use <C-w>= to restore)
vim.keymap.set("n", "<C-w><Bslash>", "<C-w>_<C-w>|")

-- Resize windows in steps greater than 1
local resize_factor = 1.2
vim.keymap.set("n", "<C-w>>", function()
  vim.cmd("vert resize " .. math.floor(vim.fn.winwidth(0) * resize_factor + 0.5))
end)
vim.keymap.set("n", "<C-w><", function()
  vim.cmd("vert resize " .. math.floor(vim.fn.winwidth(0) / resize_factor + 0.5))
end)
vim.keymap.set("n", "<C-w>+", function()
  vim.cmd("resize " .. math.floor(vim.fn.winheight(0) * resize_factor + 0.5))
end)
vim.keymap.set("n", "<C-w>-", function()
  vim.cmd("resize " .. math.floor(vim.fn.winheight(0) / resize_factor + 0.5))
end)

-- Quit all windows
vim.keymap.set("n", "<leader>Q", "<cmd>confirm qall<CR>", { silent = true })

-- Close readonly buffers with q, otherwise record macro
vim.keymap.set("n", "q", function()
  return vim.bo.readonly and "<cmd>quit<CR>" or "q"
end, { expr = true, silent = true })

-- Make all windows equal size on Vim resize
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("aug_window_management", { clear = true }),
  command = "wincmd =",
})
