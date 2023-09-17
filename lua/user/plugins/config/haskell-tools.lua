local def_opts = { silent = true }
local lspconfig_utils = require "user.plugins.config.lspconfig.utils"
vim.g.haskell_tools = {
  hls = {
    -- See nvim-lspconfig's  suggested configuration for keymaps, etc.
    on_attach = function(client, bufnr, haskell_tools)
      local opts = vim.tbl_extend("keep", def_opts, { buffer = bufnr })
      -- haskell-language-server relies heavily on codeLenses,
      -- so auto-refresh (see advanced configuration) is enabled by default
      vim.keymap.set("n", "<leader>hg", haskell_tools.hoogle.hoogle_signature, opts)
      vim.keymap.set("n", "<space>ea", haskell_tools.lsp.buf_eval_all, opts)

      lspconfig_utils.on_attach(client, bufnr)
    end,
    settings = {
      haskell = {
        formattingProvider = "fourmolu",
      },
    },
  },
}

local ht = require "haskell-tools"
-- Suggested keymaps that do not depend on haskell-language-server
-- Toggle a GHCi repl for the current package
vim.keymap.set("n", "<leader>ht", ht.repl.toggle, def_opts)
-- Toggle a GHCi repl for the current buffer
vim.keymap.set("n", "<leader>hf", function() ht.repl.toggle(vim.api.nvim_buf_get_name(0)) end, def_opts)
vim.keymap.set("n", "<leader>hq", ht.repl.quit, def_opts)
