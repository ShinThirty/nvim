-- Set up lspconfig.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local lspconfig = require "lspconfig"
local navic = require "nvim-navic"
local saga = require "lspsaga"
saga.init_lsp_saga()

local keymap = function(mode, lhs, rhs) vim.keymap.set(mode, lhs, rhs, { silent = true }) end

-- Float terminal
keymap("n", "<leader>t", "<cmd>Lspsaga open_floaterm<CR>")
-- Close floaterm
keymap("t", "<leader>t", [[<C-\><C-n><cmd>Lspsaga close_floaterm<CR>]])

local on_attach = function(client, bufnr)
  local sc = client.server_capabilities

  -- Code Action
  if sc.codeActionProvider then keymap({ "n", "v" }, "<leader>ca", "<cmd>Lspsaga code_action<CR>") end

  -- Definition
  if sc.definitionProvider or sc.declarationProvider then
    keymap("n", "gd", "<cmd>Lspsaga peek_definition<CR>")
    keymap("n", "gD", "<cmd>lua vim.lsp.buf.definition()<CR>")
  end

  -- Show line diagnostics
  keymap("n", "<leader>cd", "<cmd>Lspsaga show_line_diagnostics<CR>")

  -- Show cursor diagnostic
  keymap("n", "<leader>cd", "<cmd>Lspsaga show_cursor_diagnostics<CR>")

  -- Diagnsotic jump can use `<c-o>` to jump back
  keymap("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>")
  keymap("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>")

  -- Only jump to error
  keymap("n", "[E", function() require("lspsaga.diagnostic").goto_prev { severity = vim.diagnostic.severity.ERROR } end)
  keymap("n", "]E", function() require("lspsaga.diagnostic").goto_next { severity = vim.diagnostic.severity.ERROR } end)

  -- Formatting
  if sc.documentFormattingProvider then keymap("n", "<leader>f", "<cmd>lua vim.lsp.buf.format { async = true }<CR>") end
  if sc.documentRangeFormattingProvider then
    keymap("x", "<leader>f", "<cmd>lua vim.lsp.buf.format { async = true }<CR>")
  end

  -- Document Symbols
  if sc.documentSymbolProvider then navic.attach(client, bufnr) end

  -- Hover Doc
  if sc.hoverProvider then keymap("n", "K", "<cmd>Lspsaga hover_doc<CR>") end

  -- Implementation and Reference
  if sc.implementationProvider or sc.referencesProvider then keymap("n", "gh", "<cmd>Lspsaga lsp_finder<CR>") end

  -- Outline
  keymap("n", "<leader>o", "<cmd>LSoutlineToggle<CR>")

  -- Rename
  if sc.renameProvider then keymap("n", "<leader>re", "<cmd>Lspsaga rename<CR>") end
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
    null_ls.builtins.code_actions.gitsigns,

    null_ls.builtins.formatting.prettier,
    null_ls.builtins.formatting.stylua,
  },
}
