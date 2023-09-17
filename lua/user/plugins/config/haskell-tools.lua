local def_opts = { silent = true }
local lspconfig_utils = require "user.plugins.config.lspconfig.utils"
local map = require("user.utils").keymap_set
vim.g.haskell_tools = {
  hls = {
    -- See nvim-lspconfig's  suggested configuration for keymaps, etc.
    on_attach = function(client, bufnr, haskell_tools)
      local opts = vim.tbl_extend("keep", def_opts, { buffer = bufnr })
      -- haskell-language-server relies heavily on codeLenses,
      -- so auto-refresh (see advanced configuration) is enabled by default
      map(
        "n",
        "<leader>hg",
        haskell_tools.hoogle.hoogle_signature,
        opts,
        "Hoogle search for the type signature of the definition under the cursor"
      )
      map("n", "<space>ea", haskell_tools.lsp.buf_eval_all, opts, "Evaluate all code snippets")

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
map("n", "<leader>ht", ht.repl.toggle, def_opts, "Toggle a GHCi repl for the current package")
map(
  "n",
  "<leader>hf",
  function() ht.repl.toggle(vim.api.nvim_buf_get_name(0)) end,
  def_opts,
  "Toggle a GHCi repl for the current buffer"
)
map("n", "<leader>hq", ht.repl.quit, def_opts, "Quit the GHCi repl")
