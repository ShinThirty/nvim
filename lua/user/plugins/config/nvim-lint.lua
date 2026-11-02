local lint = require "lint"

-- Configure linters by filetype
lint.linters_by_ft = {
  markdown = { "markdownlint" },
  lua = { "selene" },
  zsh = { "zsh" },
  sh = { "zsh" },
  bash = { "zsh" },
}

-- golangci-lint is the parent repo's (its Brewfile go lines), so not on Windows.
-- gopls already reports vet's and staticcheck's findings as you type. It lints
-- the package on disk, so it runs on read and write (below), not with the rest
local golangcilint = vim.fn.executable "golangci-lint" == 1
if golangcilint then table.insert(lint.linters.golangcilint.args, 2, "--disable=staticcheck,govet") end

-- Custom linter for trailing whitespace (replaces trail_space)
lint.linters.trail_space = {
  cmd = "grep",
  stdin = false,
  args = { "-n", "-E", [[\s+$]] },
  stream = "stdout",
  ignore_exitcode = true,
  parser = require("lint.parser").from_pattern([[^(%d+):.*]], { "lnum" }, nil, {
    source = "trail_space",
    severity = vim.diagnostic.severity.WARN,
  }),
}

-- Add trail_space to all text-based files
for _, ft in ipairs { "lua", "python", "javascript", "typescript", "go", "rust", "c", "cpp" } do
  if lint.linters_by_ft[ft] then
    table.insert(lint.linters_by_ft[ft], "trail_space")
  else
    lint.linters_by_ft[ft] = { "trail_space" }
  end
end

-- Use custom markdownlint config
lint.linters.markdownlint.args = { "--config", vim.fn.stdpath "config" .. "/.markdownlintrc", "--" }

-- Auto-lint on these events
local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = lint_augroup,
  callback = function() lint.try_lint() end,
})
if golangcilint then
  vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
    group = lint_augroup,
    pattern = "*.go",
    callback = function() lint.try_lint "golangcilint" end,
  })
end
