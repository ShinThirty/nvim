local lspconfig_present, lspconfig = pcall(require, "lspconfig")
if not lspconfig_present then return end
local lspconfig_utils = require "user.plugins.config.lspconfig.utils"

local yaml_companion = require "yaml-companion"
local yamlls_config = yaml_companion.setup {
  lspconfig = {
    on_attach = lspconfig_utils.on_attach,
    capabilities = lspconfig_utils.capabilities,
  },
}
lspconfig.yamlls.setup(yamlls_config)

vim.keymap.set("n", "<leader>ys", yaml_companion.open_ui_select)
