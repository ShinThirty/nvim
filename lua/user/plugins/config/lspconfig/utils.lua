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
local goto_preview_present, goto_preview = pcall(require, "goto-preview")

-- Use the following when ls attches to a buffer
M.on_attach = function(client, bufnr)
  -- Mappings
  local opts = { buffer = bufnr, silent = true }
  -- Diagnsotic jump can use `<c-o>` to jump back
  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
  vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
  -- Only jump to error
  vim.keymap.set("n", "[E", function() vim.diagnostic.goto_prev { severity = vim.diagnostic.severity.ERROR } end, opts)
  vim.keymap.set("n", "]E", function() vim.diagnostic.goto_next { severity = vim.diagnostic.severity.ERROR } end, opts)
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
  vim.keymap.set({ "n", "x" }, "<leader>ca", "<cmd>CodeActionMenu<CR>", opts)
  -- Code Lens
  vim.keymap.set("n", "<leader>cl", vim.lsp.codelens.run, opts)
  -- Definition
  vim.keymap.set("n", "gD", vim.lsp.buf.definition, opts)
  -- Preview if goto-preview is installed
  if goto_preview_present then
    vim.keymap.set("n", "gd", goto_preview.goto_preview_definition, opts)
    vim.keymap.set("n", "q", goto_preview.close_all_win, opts)
  end
  -- Hover Doc
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  -- Implementation
  vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts)
  -- Rename
  vim.keymap.set("n", "<leader><leader>r", vim.lsp.buf.rename, opts)
  -- References
  vim.keymap.set("n", "<leader>gh", vim.lsp.buf.references, opts)
  -- All workspace diagnostics
  vim.keymap.set("n", "<leader>aa", vim.diagnostic.setqflist, opts)
  -- All workspace errors
  vim.keymap.set("n", "<leader>ae", function() vim.diagnostic.setqflist { severity = "E" } end, opts)
  -- All workspace warnings
  vim.keymap.set("n", "<leader>aw", function() vim.diagnostic.setqflist { severity = "W" } end, opts)
  -- Buffer diagnostics only
  vim.keymap.set("n", "<leader>al", vim.diagnostic.setloclist, opts)
  -- Formatting
  vim.keymap.set({ "n", "x" }, "<leader><leader>f", function() vim.lsp.buf.format { async = true } end, opts)
  -- Document Symbol
  vim.keymap.set("n", "<leader>dcs", vim.lsp.buf.document_symbol, opts)
  -- Signature Help
  vim.keymap.set("n", "<leader><leader>h", vim.lsp.buf.signature_help, opts)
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
