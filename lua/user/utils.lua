local M = {}

--- Trim newline at eof, trailing whitespace.
function M.perform_cleanup()
  local patterns = {
    -- Remove leading empty lines
    [[%s/\%^\n//e]],
    -- Remove trailing empty lines
    [[%s/$\n\+\%$//e]],
    -- Remove trailing spaces
    [[%s/\s\+$//e]],
    -- Remove trailing "\r"
    [[%s/\r\+//e]],
  }

  local view = vim.fn.winsaveview()

  for _, v in pairs(patterns) do
    vim.cmd(string.format("keepjumps keeppatterns silent! %s", v))
  end

  vim.fn.winrestview(view)
end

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

--- Quickfix toggle
--- https://vim.fandom.com/wiki/Toggle_to_open_or_close_the_quickfix_window
vim.api.nvim_create_user_command("QFix", function(bang)
  if vim.fn.getqflist({ winid = 0 }).winid ~= 0 and bang then
    vim.cmd "cclose"
  else
    vim.cmd "copen 10"
  end
end, {
  nargs = "?",
  bang = true,
  force = true,
})

--- Redraw before notifying
---@param msg string Content of the notification to show to the user.
---@param level number|nil One of the values from vim.log.levels.
function M.vim_notify(msg, level)
  vim.cmd "redraw"
  vim.notify(msg, level)
end

function M.exists_and_not_nil(t)
  if t then return next(t) ~= nil end
  return false
end

-- Set vim keymap with description
function M.keymap_set(mode, lhs, rhs, opts, description)
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("error", opts, { desc = description }))
end

return M
