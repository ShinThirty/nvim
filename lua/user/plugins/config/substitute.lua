local substitute = require "substitute"
vim.keymap.set("n", "s", function() substitute.operator() end, { noremap = true })
vim.keymap.set("n", "ss", function() substitute.line() end, { noremap = true })
vim.keymap.set("n", "S", function() substitute.eol() end, { noremap = true })
vim.keymap.set("x", "s", function() substitute.visual() end, { noremap = true })

local substitute_range = require "substitute.range"
vim.keymap.set("n", "<leader>s", function() substitute_range.operator() end, { noremap = true })
vim.keymap.set("x", "<leader>s", function() substitute_range.visual() end, { noremap = true })
vim.keymap.set("n", "<leader>ss", function() substitute_range.word() end, { noremap = true })

local substitute_exchange = require "substitute.exchange"
vim.keymap.set("n", "cx", function() substitute_exchange.operator() end, { noremap = true })
vim.keymap.set("n", "cxx", function() substitute_exchange.line() end, { noremap = true })
vim.keymap.set("x", "X", function() substitute_exchange.visual() end, { noremap = true })
vim.keymap.set("n", "cxc", function() substitute_exchange.cancel() end, { noremap = true })

local yanky_integration_present, yanky_integration = pcall(require, "yanky.integration")
if yanky_integration_present then
  substitute.setup {
    on_substitute = yanky_integration.substitute(),
  }
else
  substitute.setup {}
end
