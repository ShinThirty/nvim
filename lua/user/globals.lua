local M = {}

M.lazy_path = vim.fn.stdpath "data" .. "/lazy"
M.servers = {
  "clangd",
  "cssls",
  "emmet_language_server",
  "eslint",
  "html",
  "jsonls",
  "lua_ls",
  "ruff",
  "terraformls",
  "thriftls",
  "ty",
  "vtsls",
}

M.formatters = {
  "prettierd",
  "shellharden",
  "shfmt",
  "stylua",
}
M.linters = {
  "markdownlint",
  "selene",
}

if IS_WINDOWS then
  vim.list_extend(M.servers, {
    "powershell_es",
  })
else
  vim.list_extend(M.servers, {
    "bashls",
  })
end

return M
