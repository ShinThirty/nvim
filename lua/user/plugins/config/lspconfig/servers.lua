local M = {}

local utils = require "user.plugins.config.lspconfig.utils"

-- Common config for all servers
M.default_config = {
  on_attach = utils.on_attach,
  capabilities = utils.capabilities,
  flags = {
    debounce_text_changes = 500,
  },
}

-- Per-server overrides
M.specific_configs = {
  emmet_language_server = {
    filetypes = { "html" },
  },
  eslint = {
    settings = { format = false },
  },
  -- gopls's defaults, but for gofumpt (as conform formats on save), the run test
  -- lens, the newer govulncheck lens, and vulnerable imports reported unasked.
  -- staticcheck is left unset, for the checks gopls picks as fast and precise
  gopls = {
    on_attach = function(client, bufnr)
      utils.on_attach(client, bufnr)
      vim.lsp.codelens.enable(true, { bufnr = bufnr })
    end,
    settings = {
      gopls = {
        codelenses = { test = true, run_govulncheck = false, vulncheck = true },
        gofumpt = true,
        -- Shown when inlay hints are on (<leader>ti)
        hints = {
          assignVariableTypes = true,
          compositeLiteralFields = true,
          compositeLiteralTypes = true,
          constantValues = true,
          functionTypeParameters = true,
          parameterNames = true,
          rangeVariableTypes = true,
        },
        vulncheck = "Imports",
      },
    },
  },
  html = {
    init_options = {
      provideFormatter = false,
    },
  },
  jsonls = {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
        validate = { enable = true },
      },
    },
  },
  -- lazydev adds Neovim's runtime and plugins in the config's own Lua
  lua_ls = {
    settings = {
      Lua = {
        format = { enable = false },
        telemetry = { enable = false },
      },
    },
  },
}

return M
