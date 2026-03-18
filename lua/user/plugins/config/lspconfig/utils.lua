local M = {}

-- Snippet, autocompletion support
M.capabilities = require("blink.cmp").get_lsp_capabilities()

local navic_present, navic = pcall(require, "nvim-navic")

-- Use the following when ls attches to a buffer
M.on_attach = function(client, bufnr)
  -- Mappings
  local opts = { buffer = bufnr, silent = true }
  -- Diagnsotic jump can use `<c-o>` to jump back
  vim.keymap.set("n", "[d", function() vim.diagnostic.jump { count = -1 } end, opts)
  vim.keymap.set("n", "]d", function() vim.diagnostic.jump { count = 1 } end, opts)
  -- Only jump to error
  vim.keymap.set(
    "n",
    "[E",
    function() vim.diagnostic.jump { count = -1, severity = vim.diagnostic.severity.ERROR } end,
    opts
  )
  vim.keymap.set(
    "n",
    "]E",
    function() vim.diagnostic.jump { count = 1, severity = vim.diagnostic.severity.ERROR } end,
    opts
  )
  -- Code Action
  vim.keymap.set({ "n", "x" }, "<leader>la", vim.lsp.buf.code_action, opts)
  -- Code Lens
  vim.keymap.set("n", "<leader>ll", vim.lsp.codelens.run, opts)
  -- Hover Doc
  vim.keymap.set("n", "K", function() vim.lsp.buf.hover { border = "single" } end, opts)
  -- Rename
  vim.keymap.set("n", "<leader>lR", vim.lsp.buf.rename, opts)
  -- Signature Help
  vim.keymap.set("n", "<leader>ls", function() vim.lsp.buf.signature_help { border = "single" } end, opts)
  -- Workspace Symbol
  vim.keymap.set("n", "<leader>wss", vim.lsp.buf.workspace_symbol, opts)
  -- Attach navic if it is present
  if navic_present and client.server_capabilities.documentSymbolProvider then navic.attach(client, bufnr) end
end

return M
