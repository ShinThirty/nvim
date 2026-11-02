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
if golangcilint then
  local linter
  -- Loaded on the first Go file, as nvim-lint's definition runs two commands when
  -- it loads. That's also when it picks the package's folder or the file alone, by
  -- nvim's cwd; this picks per file, the file alone only outside a module
  lint.linters.golangcilint = function()
    if not linter then
      linter = require "lint.linters.golangcilint"
      table.insert(linter.args, 2, "--disable=staticcheck,govet")
      linter.args[#linter.args] = function()
        local file = vim.api.nvim_buf_get_name(0)
        return vim.fs.root(file, "go.mod") and vim.fs.dirname(file) or file
      end
    end
    return linter
  end
end

-- Custom linter for trailing whitespace (replaces trail_space). Its message has to
-- be a capture, as nvim-lint checks for one before adding the defaults
local function trailing_line(line)
  local lnum = line:match "^(%d+):"
  return lnum and { lnum, "Trailing whitespace" } or {}
end
lint.linters.trail_space = {
  cmd = "grep",
  stdin = false,
  args = { "-n", "-E", [[\s+$]] },
  stream = "stdout",
  ignore_exitcode = true,
  parser = require("lint.parser").from_pattern(trailing_line, { "lnum", "message" }, nil, {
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
    -- From the module's root, as golangci-lint finds the module by its cwd. Files on
    -- disk only, not oil-ssh's
    callback = function(ev)
      local file = vim.api.nvim_buf_get_name(ev.buf)
      if vim.fn.filereadable(file) == 1 then
        lint.try_lint("golangcilint", { cwd = vim.fs.root(file, "go.mod") or vim.fs.dirname(file) })
      end
    end,
  })
end
