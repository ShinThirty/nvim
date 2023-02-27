local null_present, null_ls = pcall(require, "null-ls")
if not null_present then return end

local utils = require "user.plugins.config.lspconfig.utils"

-- diagnostic sources
local diagnostics = null_ls.builtins.diagnostics
-- formatting sources
local formatting = null_ls.builtins.formatting
local sources = {
  formatting.prettierd,

  diagnostics.selene,
  formatting.stylua,

  diagnostics.shellcheck,
  diagnostics.zsh,
  formatting.beautysh,

  formatting.taplo,

  diagnostics.trail_space,

  diagnostics.markdownlint,
  diagnostics.vale,
}

null_ls.setup {
  debounce = 500,
  default_timeout = 10000,
  diagnostics_format = "#{m} (#{s})",
  sources = sources,
  on_attach = utils.on_attach,
}
