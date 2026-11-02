local conform = require "conform"

conform.setup {
  formatters_by_ft = {
    -- JavaScript/TypeScript/JSON/CSS/HTML/Markdown
    javascript = { "prettierd" },
    typescript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescriptreact = { "prettierd" },
    json = { "prettierd" },
    jsonc = { "prettierd" },
    css = { "prettierd" },
    scss = { "prettierd" },
    html = { "prettierd" },
    markdown = { "prettierd" },
    yaml = { "prettierd" },

    -- Go (the parent repo's Brewfile go lines, not mason)
    go = { "goimports", "gofumpt" },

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
      lsp_format = "fallback",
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
      lsp_format = "fallback",
      async = false,
      timeout_ms = 2000,
    }
  end,
  { desc = "Format buffer" }
)
