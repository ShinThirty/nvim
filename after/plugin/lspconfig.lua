-- Set up lspconfig.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local lspconfig = require "lspconfig"
local navic = require "nvim-navic"

local general_setup = function(client, bufnr)
  if client.server_capabilities.documentSymbolProvider then navic.attach(client, bufnr) end
end

-- bashls
-- https://github.com/mads-hartmann/bash-language-server
lspconfig.bashls.setup {
  on_attach = general_setup,
  capabilities = capabilities,
}

-- sumneko_lua
-- https://github.com/sumneko/lua-language-server
lspconfig.sumneko_lua.setup {
  on_attach = general_setup,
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
  on_attach = general_setup,
  capabilities = capabilities,
}

-- null-ls
local null_ls = require "null-ls"
null_ls.setup {
  on_attach = function(client, bufnr)
    if client.server_capabilities.documentFormattingProvider then
      vim.cmd "nnoremap <silent><buffer> <leader>f :lua vim.lsp.buf.format { async = true }<CR>"
    end

    if client.server_capabilities.documentRangeFormattingProvider then
      vim.cmd "xnoremap <silent><buffer> <leader>f :lua vim.lsp.buf.format { async = true }<CR>"
    end
  end,
  sources = {
    null_ls.builtins.code_actions.gitsigns,

    null_ls.builtins.formatting.prettier,
    null_ls.builtins.formatting.stylua,
  },
}
