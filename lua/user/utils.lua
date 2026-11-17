local M = {}

--- Open a URL or path with the system's handler (xdg-open, open, or start)
--- @param target string
function M.open(target)
  local _, err = vim.ui.open(target)
  if err then vim.notify(err, vim.log.levels.ERROR) end
end

--- Set window title
function M.set_title()
  local file = vim.fn.expand "%:p:t"
  local sep = IS_WINDOWS and "\\" or "/"
  local cwd = vim.fn.split(vim.fn.expand("%:p:h"):gsub("/", sep), sep)

  if file ~= "" then
    vim.opt.titlestring = cwd[#cwd] .. "/" .. file
  else
    vim.opt.titlestring = "Neovim"
  end
end

return M
