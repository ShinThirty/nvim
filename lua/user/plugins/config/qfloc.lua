-- Automatically quit if qf/loc is the last window opened
vim.g.qf_auto_quit = 1

-- Don't autoresize if number of items is less than 10
vim.g.qf_auto_resize = 0

-- Automatically open qf/loc list after :grep, :make
vim.g.qf_auto_open_quickfix = 1
vim.g.qf_auto_open_loclist = 1

-- Use qf/loc list local mappings to open match in split/tab/preview window
-- s - open entry in a new horizontal window
-- v - open entry in a new vertical window
-- t - open entry in a new tab
-- o - open entry and come back
-- O - open entry and close the location/quickfix window
-- p - open entry in a preview window
vim.g.qf_mapping_ack_style = 1

-- Toggle lists
vim.keymap.set("n", "<leader>tq", "<Plug>(qf_qf_toggle_stay)", { silent = true, remap = true })
vim.keymap.set("n", "<leader>tl", "<Plug>(qf_loc_toggle_stay)", { silent = true, remap = true })

-- Quit lists
vim.keymap.set("n", "<leader>tQ", function() vim.fn["_#qfloc#quit"] "qf" end, { silent = true })
vim.keymap.set("n", "<leader>tL", function() vim.fn["_#qfloc#quit"] "loc" end, { silent = true })

-- NOTE: use { and } to navigate to previous and next files in qf/loc list (comes
-- from romainl/qf-vim)

-- Commands available from 'vim-qf' plugin
-- - :Keep {pattern}
-- - :Reject {pattern}
-- - :Restore
-- - :Doline (same to :cdo and :ldo)
-- - :Dofile (same to :cfdo and :lfdo)

local aug_quickfix_list = vim.api.nvim_create_augroup("aug_quickfix_list", { clear = true })
-- Detect entering quickfix/location list and retain current location
vim.api.nvim_create_autocmd("QuickFixCmdPre", {
  pattern = "[^l]*",
  group = aug_quickfix_list,
  callback = function() vim.fn["_#qfloc#on_enter"] "qf" end,
})
vim.api.nvim_create_autocmd("QuickFixCmdPre", {
  pattern = "l*",
  group = aug_quickfix_list,
  callback = function() vim.fn["_#qfloc#on_enter"] "loc" end,
})

-- Remove single item/line using dd. Note, that buffer is still not modifiable. Other normal editing commands are not allowed
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  group = aug_quickfix_list,
  callback = function() vim.keymap.set("n", "dd", vim.fn["_#qfloc#remove_line"], { silent = true, buffer = true }) end,
})
-- Show list of unique files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  group = aug_quickfix_list,
  callback = function() vim.keymap.set("n", "L", [[:FilesOnly<CR> <bar> :copen<CR>]], { silent = true, buffer = true }) end,
})
-- Open fold and recenter screen on <Enter>
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  group = aug_quickfix_list,
  callback = function() vim.keymap.set("n", "<CR>", [[<CR>zvzz]], { silent = true, buffer = true, remap = true }) end,
})
