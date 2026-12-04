vim.opt.clipboard = "unnamed,unnamedplus"

-- Where there's no clipboard tool, as over ssh (no $DISPLAY or $WAYLAND_DISPLAY), yanks
-- go to the terminal as OSC 52, as vim's do: kitty takes them, and tmux passes them on
-- (set-clipboard on). Neovim's own OSC 52 fallback stays off while 'clipboard' is set.
-- Only yanks, to the unnamed register, + or *: deletes and changes stay in nvim, so an x
-- doesn't replace the clipboard. p pastes nvim's last yank or delete, as it would with no
-- clipboard, since an OSC 52 read makes kitty ask every time; paste from elsewhere with
-- the terminal's own paste
local function unset(name) return (vim.env[name] or "") == "" end
if not IS_WINDOWS and vim.fn.has "mac" == 0 and unset "DISPLAY" and unset "WAYLAND_DISPLAY" then
  local last = { {}, "v" }
  local function copy(lines, regtype) last = { lines, regtype } end
  local function paste() return last end
  vim.g.clipboard = {
    name = "OSC 52 yanks",
    copy = { ["+"] = copy, ["*"] = copy },
    paste = { ["+"] = paste, ["*"] = paste },
  }

  vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("osc52_yank", {}),
    callback = function()
      local e = vim.v.event
      if e.operator ~= "y" or not (e.regname == "" or e.regname == "+" or e.regname == "*") then return end
      -- A line-wise yank ends with a newline, as the clipboard tools write it
      local lines = e.regtype == "V" and vim.list_extend(vim.list_slice(e.regcontents), { "" }) or e.regcontents
      require("vim.ui.clipboard.osc52").copy "+"(lines)
    end,
  })
end
