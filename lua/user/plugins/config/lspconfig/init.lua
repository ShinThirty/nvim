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

-- Server configs
local servers = require "user.plugins.config.lspconfig.servers"

-- Apply default config to all servers
vim.lsp.config("*", servers.default_config)

-- Apply specific overrides
for name, config in pairs(servers.specific_configs) do
  vim.lsp.config(name, config)
end

-- mason-lspconfig handles vim.lsp.enable() via automatic_enable, for the servers
-- mason installs. gopls is the parent repo's: its Brewfile go lines, which
-- go install rebuilds with each new Go
if vim.fn.executable "gopls" == 1 then vim.lsp.enable "gopls" end
