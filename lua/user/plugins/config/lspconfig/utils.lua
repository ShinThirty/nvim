local M = {}

-- Snippet, autocompletion support
M.capabilities = vim.lsp.protocol.make_client_capabilities()
M.capabilities.textDocument.completion.completionItem = {
  documentationFormat = { "markdown", "plaintext" },
  snippetSupport = true,
  resolveSupport = {
    properties = {
      "documentation",
      "detail",
      "additionalTextEdits",
    },
  },
}
M.capabilities = require("cmp_nvim_lsp").default_capabilities(M.capabilities)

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
  -- Diagnsotics in floating window
  vim.keymap.set("n", "<leader>K", function()
    local float_opts = {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = "single",
      source = "if_many",
      prefix = "",
    }
    vim.diagnostic.open_float(nil, float_opts)
  end, opts)
  -- Code Action
  vim.keymap.set({ "n", "x" }, "<leader>ca", require("actions-preview").code_actions, opts)
  -- Code Lens
  vim.keymap.set("n", "<leader>cl", vim.lsp.codelens.run, opts)
  -- Definition
  vim.keymap.set("n", "gd", "<cmd>Glance definitions<CR>", opts)
  -- Type Definition
  vim.keymap.set("n", "gY", "<cmd>Glance type_definitions<CR>", opts)
  -- Implementation
  vim.keymap.set("n", "<leader>gi", "<cmd>Glance implementations<CR>", opts)
  -- References
  vim.keymap.set("n", "<leader>gh", "<cmd>Glance references<CR>", opts)
  -- Hover Doc
  vim.keymap.set("n", "K", function() vim.lsp.buf.hover { border = "single" } end, opts)
  -- Rename
  vim.keymap.set("n", "<leader><leader>r", vim.lsp.buf.rename, opts)
  -- All workspace diagnostics
  vim.keymap.set("n", "<leader>aa", vim.diagnostic.setqflist, opts)
  -- All workspace errors
  vim.keymap.set(
    "n",
    "<leader>ae",
    function() vim.diagnostic.setqflist { severity = vim.diagnostic.severity.ERROR } end,
    opts
  )
  -- All workspace warnings
  vim.keymap.set(
    "n",
    "<leader>aw",
    function() vim.diagnostic.setqflist { severity = vim.diagnostic.severity.WARN } end,
    opts
  )
  -- Buffer diagnostics only
  vim.keymap.set("n", "<leader>al", vim.diagnostic.setloclist, opts)
  -- Formatting
  vim.keymap.set({ "n", "x" }, "<leader><leader>f", function() vim.lsp.buf.format { async = true } end, opts)
  -- Document Symbol
  vim.keymap.set("n", "<leader>dcs", vim.lsp.buf.document_symbol, opts)
  -- Signature Help
  vim.keymap.set("n", "<leader><leader>h", function() vim.lsp.buf.signature_help { border = "single" } end, opts)
  -- Workspace Symbol
  vim.keymap.set("n", "<leader>wss", vim.lsp.buf.workspace_symbol, opts)
  -- Format on save if formatting is available
  if
    client.server_capabilities.documentFormattingProvider
    or client.server_capabilities.documentRangeFormattingProvider
  then
    local group = vim.api.nvim_create_augroup("lsp_format_onsave", { clear = false })
    vim.api.nvim_clear_autocmds { buffer = bufnr, group = group }
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = bufnr,
      callback = function() vim.lsp.buf.format { timeout_ms = 2000 } end,
      desc = "Format using lsp/null-ls on save.",
      group = group,
    })
  end
  -- Attach navic if it is present
  if navic_present and client.server_capabilities.documentSymbolProvider then navic.attach(client, bufnr) end
end

return M
