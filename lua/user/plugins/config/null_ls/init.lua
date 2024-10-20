local null_present, null_ls = pcall(require, "null-ls")
if not null_present then return end

local utils = require "user.plugins.config.lspconfig.utils"

-- diagnostic sources
local diagnostics = null_ls.builtins.diagnostics
-- formatting sources
local formatting = null_ls.builtins.formatting
local sources = {
  diagnostics.markdownlint,
  diagnostics.selene,
  diagnostics.trail_space,
  diagnostics.vale,
  diagnostics.zsh,
  formatting.prettierd,
  formatting.shellharden,
  formatting.shfmt,
  formatting.stylua,
}

null_ls.setup {
  debounce = 500,
  default_timeout = 10000,
  diagnostics_format = "#{m} (#{s})",
  sources = sources,
  on_attach = utils.on_attach,
}
