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

M.refactoring = function()
  vim.api.nvim_create_user_command(
    "ExtractFunction",
    function() require("refactoring").refactor "Extract Function" end,
    {
      force = true,
      range = true,
    }
  )
  vim.api.nvim_create_user_command(
    "ExtractVariable",
    function() require("refactoring").refactor "Extract Variable" end,
    {
      force = true,
      range = true,
    }
  )
  vim.api.nvim_create_user_command(
    "ExtractFunctionToFile",
    function() require("refactoring").refactor "Extract Function To File" end,
    {
      force = true,
      range = true,
    }
  )
end

M.illuminate = function()
  require("illuminate").configure {
    -- filetypes_denylist: filetypes to not illuminate, this overrides filetypes_allowlist
    filetypes_denylist = {
      "alpha",
      "dirvish",
      "fugitive",
      "help",
      "undotree",
      "oil",
    },
  }
end

M.undotree = function() vim.keymap.set("n", "<leader>[", vim.cmd["UndotreeToggle"], { silent = true }) end

return M
