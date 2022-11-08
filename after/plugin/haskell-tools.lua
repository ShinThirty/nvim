local ht = require "haskell-tools"
ht.setup {
  hls = {
    -- See nvim-lspconfig's  suggested configuration for keymaps, etc.
    on_attach = function(client, bufnr)
      local opts = { noremap = true, silent = true, buffer = bufnr }
      -- haskell-language-server relies heavily on codeLenses,
      -- so auto-refresh (see advanced configuration) is enabled by default
      vim.keymap.set("n", "<leader>hg", ht.hoogle.hoogle_signature, opts)

      require("nvim-navic").attach(client, bufnr)
    end,
  },
}
