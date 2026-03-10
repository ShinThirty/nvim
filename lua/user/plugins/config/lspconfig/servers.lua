local M = {}

local _, lspconfig_util = pcall(require, "lspconfig.util")
local utils = require "user.plugins.config.lspconfig.utils"

-- Specific server config
M.specific_configs = {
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
    cmd = IS_WINDOWS and { "vscode-html-language-server.cmd", "--stdio" } or nil,
    -- Disable builtin formatter
    init_options = {
      provideFormatter = false,
    },
  },
  cssls = IS_WINDOWS and {
    cmd = { "vscode-css-language-server.cmd", "--stdio" },
  } or nil,
  eslint = {
    cmd = IS_WINDOWS and { "vscode-eslint-language-server.cmd", "--stdio" } or nil,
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

-- Windows-only servers
if IS_WINDOWS then
  M.specific_configs.powershell_es = {
    bundle_path = require("user.globals").home_path .. [[\scoop\apps\powershelleditorservices\current]],
  }
end

-- Unix-only servers
if not IS_WINDOWS then
  M.specific_configs.json_ls = {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
        validate = { enable = true },
      },
    },
  }
end

-- Common config for all servers
M.default_config = {
  on_attach = utils.on_attach,
  capabilities = utils.capabilities,
  flags = {
    debounce_text_changes = 500,
  },
}

return M
