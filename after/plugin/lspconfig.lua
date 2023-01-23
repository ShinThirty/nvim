-- Set up lspconfig.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local lspconfig = require "lspconfig"
local utils = require "shinthirty.utils"
local map = function(mode, lhs, rhs) utils.map(mode, lhs, rhs, { silent = true }) end
local on_attach = utils.on_attach

-- Code Action
map({ "n", "x" }, "<leader>ca", "<cmd>CodeActionMenu<CR>")
-- Code Lens
map("n", "<leader>cl", "<cmd>lua vim.lsp.codelens.run()<CR>")
-- Definition
map("n", "gD", "<cmd>lua vim.lsp.buf.definition()<CR>")
-- Diagnsotic jump can use `<c-o>` to jump back
map("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<CR>")
map("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<CR>")
-- Only jump to error
map("n", "[E", function() vim.diagnostic.goto_prev { severity = vim.diagnostic.severity.ERROR } end)
map("n", "]E", function() vim.diagnostic.goto_next { severity = vim.diagnostic.severity.ERROR } end)
-- All workspace diagnostics
map("n", "<leader>aa", [[<cmd>lua vim.diagnostic.setqflist()<CR>]])
-- All workspace errors
map("n", "<leader>ae", [[<cmd>lua vim.diagnostic.setqflist({severity = "E"})<CR>]])
-- All workspace warnings
map("n", "<leader>aw", [[<cmd>lua vim.diagnostic.setqflist({severity = "W"})<CR>]])
-- Buffer diagnostics only
map("n", "<leader>al", [[<cmd>lua vim.diagnostic.setloclist()<CR>]])
-- Formatting
map({ "n", "x" }, "<leader><leader>f", "<cmd>lua vim.lsp.buf.format { async = true }<CR>")
-- Document Symbol
map("n", "<leader>dcs", "<cmd>lua vim.lsp.buf.document_symbol()<CR>")
-- Hover Doc
map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
-- Implementation
map("n", "<leader>gi", "<cmd>lua vim.lsp.buf.implementation()<CR>")
-- References
map("n", "<leader>gh", "<cmd>lua vim.lsp.buf.references()<CR>")
-- Rename
require("inc_rename").setup {
  input_buffer_type = "dressing",
}
map("n", "<leader><leader>r", ":IncRename ")
-- Signature Help
map("n", "<leader><leader>h", [[<cmd>lua vim.lsp.buf.signature_help()<CR>]])
-- Workspace Symbol
map("n", "<leader>wss", "<cmd>lua vim.lsp.buf.workspace_symbol()<CR>")

-- bashls
-- https://github.com/mads-hartmann/bash-language-server
lspconfig.bashls.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- jsonls
-- https://github.com/hrsh7th/vscode-langservers-extracted
lspconfig.jsonls.setup {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
}

-- marksman
-- https://github.com/artempyanykh/marksman
lspconfig.marksman.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- pylsp
-- https://github.com/python-lsp/python-lsp-server
lspconfig.pylsp.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- sumneko_lua
-- https://github.com/sumneko/lua-language-server
lspconfig.sumneko_lua.setup {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = {
        -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
        version = "LuaJIT",
      },
      diagnostics = {
        -- Get the language server to recognize the `vim` global
        globals = { "vim" },
      },
      workspace = {
        -- Make the server aware of Neovim runtime files
        library = vim.api.nvim_get_runtime_file("", true),
      },
      -- Do not send telemetry data containing a randomized but unique identifier
      telemetry = {
        enable = false,
      },
    },
  },
}

-- taplo
-- https://taplo.tamasfe.dev/cli/usage/language-server.html
lspconfig.taplo.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- vimls
-- https://github.com/iamcco/vim-language-server
lspconfig.vimls.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- yamlls
-- https://github.com/redhat-developer/yaml-language-server
local yaml_companion = require "yaml-companion"
map("n", "<leader>ys", [[<cmd>lua require("yaml-companion").open_ui_select()<CR>]])
local yamlls_config = yaml_companion.setup {
  lspconfig = {
    on_attach = on_attach,
    capabilities = capabilities,
  },
}
lspconfig.yamlls.setup(yamlls_config)

-- null-ls
-- https://github.com/jose-elias-alvarez/null-ls.nvim
local null_ls = require "null-ls"
-- diagnostic sources
local diagnostics = null_ls.builtins.diagnostics
-- formatting sources
local formatting = null_ls.builtins.formatting
null_ls.setup {
  on_attach = on_attach,
  sources = {
    formatting.prettier,

    diagnostics.selene,
    formatting.stylua,

    diagnostics.shellcheck,
    diagnostics.zsh,
    formatting.beautysh,

    formatting.taplo,

    diagnostics.vint.with { extra_args = { "--enable-neovim" } },

    diagnostics.trail_space,
  },
}
