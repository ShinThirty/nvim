local M = {}

local _, lspconfig_util = pcall(require, "lspconfig.util")
local utils = require "user.plugins.config.lspconfig.utils"

-- Specific server config
M.specific_configs = {
  json_ls = {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
        validate = { enable = true },
      },
    },
  },
  pylsp = {
    settings = {
      pylsp = {
        plugins = {
          flake8 = {
            maxLineLength = 120,
          },
          pycodestyle = {
            maxLineLength = 120,
          },
        },
      },
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        format = {
          enable = false,
        },
        telemetry = {
          enable = false,
        },
      },
    },
  },
  html = {
    cmd = { "vscode-html-language-server.cmd", "--stdio" },
    -- Disable builtin formatter
    init_options = {
      provideFormatter = false,
    },
  },
  cssls = {
    cmd = { "vscode-css-language-server.cmd", "--stdio" },
  },
  eslint = {
    cmd = { "vscode-eslint-language-server.cmd", "--stdio" },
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
  emmet_ls = {
    filetypes = { "html" },
  },
}

-- Common config for all servers
M.default_config = {
  on_attach = utils.on_attach,
  capabilities = utils.capabilities,
  flags = {
    debounce_text_changes = 500,
  },
}

return M
