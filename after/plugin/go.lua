local capabilities = require("cmp_nvim_lsp").default_capabilities()
local go = require "go"
local golsp = require "go.lsp"
local utils = require "shinthirty.utils"
go.setup {
  lsp_cfg = {
    capabilities = capabilities,
  },
  lsp_on_attach = function(client, bufnr)
    golsp.gopls_on_attach(client, bufnr)
    utils.on_attach(client, bufnr)
  end,
  lsp_keymaps = false,
  lsp_diag_hdlr = false,
  dap_debug_keymap = false,
  dap_debug_gui = false,
  textobjects = false,
}
