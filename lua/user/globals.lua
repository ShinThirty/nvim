local M = {}

M.home_path = vim.fn.expand "$HOME"
M.config_path = vim.fn.stdpath "config"
M.lazy_path = vim.fn.stdpath "data" .. "/lazy"
M.servers = {
  "clangd",
  "cssls",
  "emmet_ls",
  "eslint",
  "html",
  "jsonls",
  "lua_ls",
  "ruff",
  "terraformls",
  "ty",
  "vimls",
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
    -- Not enabled: typescript-tools runs the tsserver it installs
    "ts_ls",
  })
end

return M
