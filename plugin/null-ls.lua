local null_ls = require "null-ls"

null_ls.setup {
  on_attach = function(client, _)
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
