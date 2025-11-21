-- Default diagnostic settings
vim.diagnostic.config {
  virtual_text = {
    source = "if_many",
    prefix = " ",
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = false,
}

-- Setup neodev BEFORE lspconfig
local neodev_present, neodev = pcall(require, "neodev")
if not neodev_present then return end
neodev.setup {}

-- Server configs
local servers = require "user.plugins.config.lspconfig.servers"

-- Setup language servers
for _, lsp in ipairs(require("user.globals").servers) do
  local config = servers.specific_configs[lsp] or {}
  config = vim.tbl_extend("keep", config, servers.default_config)
  vim.lsp.config(lsp, config)
  vim.lsp.enable(lsp)
end
