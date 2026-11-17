-- Contains configs for plugins
local M = {}

M.neogen = function() require("neogen").setup { enabled = true } end

M.oil = function()
  local oil = require "oil"
  oil.setup()
  vim.keymap.set("n", "-", oil.open, { desc = "Open parent directory" })
end

return M
