local M = {}

M.home_path = vim.fn.expand "$HOME"
M.config_path = vim.fn.stdpath "config"
M.lazy_path = vim.fn.stdpath "data" .. "/lazy"
M.parsers = {
  "bash",
  "c_sharp",
  "comment",
  "css",
  "go",
  "gomod",
  "gowork",
  "haskell",
  "html",
  "ini",
  "java",
  "javascript",
  "json",
  "lua",
  "python",
  "scala",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}
M.servers = {
  "basedpyright",
  "bashls",
  "clangd",
  "cssls",
  "emmet_ls",
  "eslint",
  "html",
  "jsonls",
  "lua_ls",
  "terraformls",
}

return M
