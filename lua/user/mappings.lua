local map = vim.keymap.set
local utils = require "user.utils"
local s_opts = { silent = true }

-- Open url at cursor in browser
map("n", "<leader>ou", function()
  local pos = vim.api.nvim_win_get_cursor(0)
  local col, _ = vim.api.nvim_get_current_line():find "https?"
  if not col then return end
  vim.api.nvim_win_set_cursor(0, { pos[1], col - 1 })
  utils.open_url(vim.fn.expand "<cfile>")
  vim.api.nvim_win_set_cursor(0, pos)
end, s_opts)

-- Open plugin repository at cursor in browser
map("n", "<leader>or", function() utils.open_url(vim.fn.expand "<cfile>", "https://github.com/") end, s_opts)

-- Windows-specific keymaps
if IS_WINDOWS then
  -- Open Explorer at cwd
  map("n", "<leader><leader>e", function()
    utils.launch_ext_prog("explorer", vim.fn.shellescape(vim.fn.expand "%:p:h"))
  end, s_opts)
end
