local conform = require "conform"

conform.setup {
  formatters_by_ft = {
    -- JavaScript/TypeScript/JSON/CSS/HTML/Markdown
    javascript = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    json = { "prettierd", "prettier", stop_after_first = true },
    jsonc = { "prettierd", "prettier", stop_after_first = true },
    css = { "prettierd", "prettier", stop_after_first = true },
    scss = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
    yaml = { "prettierd", "prettier", stop_after_first = true },

    -- Lua
    lua = { "stylua" },

    -- Shell
    sh = { "shellharden", "shfmt" },
    bash = { "shellharden", "shfmt" },
    zsh = { "shellharden", "shfmt" },
  },

  -- Format on save
  format_on_save = function(bufnr)
    -- Disable for certain filetypes
    local ignore_filetypes = { "sql", "java" }
    if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then return end

    return {
      timeout_ms = 2000,
      lsp_fallback = true,
    }
  end,

  -- Customize formatters
  formatters = {
    shfmt = {
      prepend_args = { "-i", "2", "-ci" }, -- 2 space indent, indent switch cases
    },
  },
}

-- Manual format keymap (same as your current <leader><leader>f)
vim.keymap.set(
  { "n", "v" },
  "<leader><leader>f",
  function()
    conform.format {
      lsp_fallback = true,
      async = false,
      timeout_ms = 2000,
    }
  end,
  { desc = "Format buffer" }
)
