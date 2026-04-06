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

-- Toggle alternate values (true/false, yes/no, etc.)
local alternates = {
  ["true"] = "false",
  ["True"] = "False",
  ["TRUE"] = "FALSE",
  ["yes"] = "no",
  ["Yes"] = "No",
  ["on"] = "off",
  ["On"] = "Off",
  ["ON"] = "OFF",
  ["1"] = "0",
}
-- Build reverse mappings
for k, v in pairs(vim.deepcopy(alternates)) do
  alternates[v] = k
end

map("n", "<leader>ta", function()
  local word = vim.fn.expand "<cword>"
  local alt = alternates[word]
  if alt then vim.cmd("normal! ciw" .. alt) end
end, s_opts)

-- Toggle undotree (built-in, Neovim 0.12+)
map("n", "<leader>[", vim.cmd.Undotree, s_opts)

-- Ctrl-/ commenting (uses built-in gc/gcc from Neovim 0.10+)
map("n", "<C-/>", "gcc", { remap = true, silent = true })
map("i", "<C-/>", "<C-o>gcc", { remap = true, silent = true })
map("v", "<C-/>", "gc", { remap = true, silent = true })

-- Windows-specific keymaps
if IS_WINDOWS then
  -- Open Explorer at cwd
  map(
    "n",
    "<leader><leader>e",
    function() utils.launch_ext_prog("explorer", vim.fn.shellescape(vim.fn.expand "%:p:h")) end,
    s_opts
  )
end
