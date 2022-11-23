local utils = require "shinthirty.utils"
local def_opts = { noremap = true, silent = true }
local ht = require "haskell-tools"
ht.setup {
  hls = {
    -- See nvim-lspconfig's  suggested configuration for keymaps, etc.
    on_attach = function(client, bufnr)
      local opts = vim.tbl_extend("keep", def_opts, { buffer = bufnr })
      -- haskell-language-server relies heavily on codeLenses,
      -- so auto-refresh (see advanced configuration) is enabled by default
      utils.map("n", "<leader>hg", ht.hoogle.hoogle_signature, opts)

      utils.on_attach(client, bufnr)
    end,
    settings = {
      haskell = {
        formattingProvider = "fourmolu",
      },
    },
  },
}
-- Suggested keymaps that do not depend on haskell-language-server
-- Toggle a GHCi repl for the current package
utils.map("n", "<leader>ht", ht.repl.toggle, def_opts)
-- Toggle a GHCi repl for the current buffer
utils.map("n", "<leader>hf", function() ht.repl.toggle(vim.api.nvim_buf_get_name(0)) end, def_opts)
utils.map("n", "<leader>hq", ht.repl.quit, def_opts)
