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
  "pascal",
  "python",
  "scala",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}
M.servers = {
  "cssls",
  "emmet_ls",
  "eslint",
  "html",
  "lua_ls",
  "vimls",
}

if IS_WINDOWS then
  vim.list_extend(M.servers, {
    "powershell_es",
  })
else
  vim.list_extend(M.servers, {
    "basedpyright",
    "bashls",
    "clangd",
    "jsonls",
    "terraformls",
  })
end

return M
