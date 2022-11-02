-- Set up lspconfig.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local lspconfig = require "lspconfig"
local navic = require "nvim-navic"
local keymap = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { silent = true }) end

-- Code Action
keymap({ "n", "v" }, "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
-- Code Lens
keymap("n", "<leader>cl", "<cmd>lua vim.lsp.codelens.run()<CR>")
-- Definition
keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
-- Diagnsotic jump can use `<c-o>` to jump back
keymap("n", "[d", "<cmd>lua vim.diagnostic.goto_prev { wrap = false }<CR>")
keymap("n", "]d", "<cmd>lua vim.diagnostic.goto_next { wrap = false }<CR>")
-- Only jump to error
keymap("n", "[E", function() vim.diagnostic.goto_prev { severity = vim.diagnostic.severity.ERROR } end)
keymap("n", "]E", function() vim.diagnostic.goto_next { severity = vim.diagnostic.severity.ERROR } end)
-- All workspace diagnostics
keymap("n", "<leader>aa", [[<cmd>lua vim.diagnostic.setqflist()<CR>]])
-- All workspace errors
keymap("n", "<leader>ae", [[<cmd>lua vim.diagnostic.setqflist({severity = "E"})<CR>]])
-- All workspace warnings
keymap("n", "<leader>aw", [[<cmd>lua vim.diagnostic.setqflist({severity = "W"})<CR>]])
-- Buffer diagnostics only
keymap("n", "<leader>d", [[<cmd>lua vim.diagnostic.setloclist()<CR>]])
-- Formatting
keymap({ "n", "x" }, "<leader>f", "<cmd>lua vim.lsp.buf.format { async = true }<CR>")
-- Document Symbol
keymap("n", "<leader>sd", "<cmd>lua vim.lsp.buf.document_symbol()<CR>")
-- Hover Doc
keymap("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
-- Implementation
keymap("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>")
-- References
keymap("n", "gh", "<cmd>lua vim.lsp.buf.references()<CR>")
-- Outline
keymap("n", "<leader>o", "<cmd>LSoutlineToggle<CR>")
-- Rename
keymap("n", "<leader>re", "<cmd>lua vim.lsp.buf.rename()<CR>")
-- Signature Help
keymap("n", "<leader>sh", [[<cmd>lua vim.lsp.buf.signature_help()<CR>]])
-- Workspace Symbol
keymap("n", "<leader>sw", "<cmd>lua vim.lsp.buf.workspace_symbol()<CR>")

local on_attach = function(client, bufnr)
  local sc = client.server_capabilities
  if sc.documentSymbolProvider then navic.attach(client, bufnr) end
end

-- bashls
-- https://github.com/mads-hartmann/bash-language-server
lspconfig.bashls.setup {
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

-- vimls
-- https://github.com/iamcco/vim-language-server
lspconfig.vimls.setup {
  on_attach = on_attach,
  capabilities = capabilities,
}

-- null-ls
-- https://github.com/jose-elias-alvarez/null-ls.nvim
local null_ls = require "null-ls"
null_ls.setup {
  on_attach = on_attach,
  sources = {
    null_ls.builtins.formatting.prettier,
    null_ls.builtins.formatting.stylua,
  },
}
