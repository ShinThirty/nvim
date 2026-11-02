local M = {}

local lspconfig_util = require "lspconfig.util"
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
  emmet_ls = {
    filetypes = { "html" },
  },
  eslint = {
    root_dir = lspconfig_util.root_pattern(
      ".eslintrc",
      ".eslintrc.js",
      ".eslintrc.cjs",
      ".eslintrc.yaml",
      ".eslintrc.yml",
      ".eslintrc.json",
      "package.json",
      ".git"
    ),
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
  lua_ls = {
    on_init = function(client)
      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if
          path ~= vim.fn.stdpath "config"
          and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
        then
          return
        end
      end

      client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
        runtime = {
          version = "LuaJIT",
          path = {
            "lua/?.lua",
            "lua/?/init.lua",
          },
        },
        workspace = {
          checkThirdParty = false,
          library = {
            vim.env.VIMRUNTIME,
          },
        },
      })
    end,
    settings = {
      Lua = {
        format = { enable = false },
        telemetry = { enable = false },
      },
    },
  },
}

return M
