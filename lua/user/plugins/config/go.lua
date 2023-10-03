local go = require "go"
local golsp = require "go.lsp"
local lspconfig_utils = require "user.plugins.config.lspconfig.utils"
go.setup {
  lsp_cfg = {
    capabilities = lspconfig_utils.capabilities,
  },
  lsp_on_attach = function(client, bufnr)
    golsp.gopls_on_attach(client, bufnr)
    lspconfig_utils.on_attach(client, bufnr)
  end,
  lsp_keymaps = false,
  diagnostic = {
    hdlr = false,
  },
  dap_debug_keymap = false,
  dap_debug_gui = false,
  textobjects = false,
}
