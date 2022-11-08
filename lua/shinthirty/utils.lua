local M = {}

-- Key map function
M.map = function(mode, lhs, rhs, opts)
  local options = {}
  if opts then options = vim.tbl_extend("force", options, opts) end
  vim.keymap.set(mode, lhs, rhs, options)
end

-- General LSP on_attach function
M.on_attach = function(client, bufnr)
  local sc = client.server_capabilities
  if sc.documentSymbolProvider then require("nvim-navic").attach(client, bufnr) end
end

return M
