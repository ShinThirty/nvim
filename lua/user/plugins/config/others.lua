-- Contains configs for plugins
local M = {}

M.luasnip = function() require("luasnip.loaders.from_vscode").lazy_load() end

M.haskell_snippets = function()
  local ls = require "luasnip"
  local haskell_snippets = require("haskell-snippets").all
  ls.add_snippets("haskell", haskell_snippets, { key = "haskell" })
end

M.neogen = function() require("neogen").setup { enabled = true } end

M.oil = function()
  local oil = require "oil"
  oil.setup()
  vim.keymap.set("n", "-", oil.open, { desc = "Open parent directory" })
end

return M
