local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- The project this nvim's session (persistence.nvim) belongs to: the first one entered,
-- or the restored session's. The cwd follows each file, but the session saves under this
local session_root

local group = augroup("on_bufenter", { clear = true })
autocmd("BufEnter", {
  callback = function() vim.opt_local.formatoptions:remove { "r", "o" } end,
  desc = "After pressing <Enter> in insert mode, and on 'o' or 'O', disable inserting comment leader.",
  group = group,
  pattern = "*",
})
autocmd("BufEnter", {
  -- From the file, the nearest of either; special buffers (help, oil, terminals) search
  -- from the cwd. Not while a session loads, so it ends in the session's own cwd
  callback = function(ev)
    if vim.g.SessionLoad then return end
    local root = vim.fs.root(ev.buf, { { ".git", "Makefile" } })
    if root then
      vim.cmd.cd(root)
      session_root = session_root or root
    end
  end,
  desc = "Changes the working directory to the project root of the file one enters.",
  group = group,
  pattern = "*",
})
autocmd("BufEnter", {
  callback = function() require("user.utils").set_title() end,
  desc = "Set application window title.",
  group = group,
  pattern = "*",
})

group = augroup("session_root", { clear = true })
autocmd("User", {
  callback = function() session_root = vim.fn.getcwd() end,
  desc = "A restored session's project is the one it saves under.",
  group = group,
  pattern = "PersistenceLoadPost",
})
autocmd("User", {
  callback = function()
    if session_root then vim.cmd.cd(session_root) end
  end,
  desc = "Save the session under its project, not that of the file last entered.",
  group = group,
  pattern = "PersistenceSavePre",
})

group = augroup("highlight_onyank", { clear = true })
autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank { higroup = "IncSearch", timeout = 500, on_visual = true, on_macro = true }
  end,
  desc = "Highlight selection on yank.",
  group = group,
  pattern = "*",
})

group = augroup("update_file", { clear = true })
autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  callback = function()
    local regex = vim.regex [[\(c\|r.?\|!\|t\)]]
    local mode = vim.api.nvim_get_mode()["mode"]
    if (not regex:match_str(mode)) and vim.fn.getcmdwintype() == "" then vim.cmd "checktime" end
  end,
  desc = "If the file is changed outside of neovim, reload it automatically.",
  group = group,
  pattern = "*",
})
autocmd("FileChangedShellPost", {
  callback = function() vim.notify("File changed on disk. Buffer reloaded!", vim.log.levels.WARN) end,
  desc = "If the file is changed outside of neovim, reload it automatically.",
  group = group,
  pattern = "*",
})

group = augroup("restore_cur_pos", { clear = true })
autocmd("BufReadPost", {
  command = [[if line("'\"") > 1 && line("'\"") <= line("$") | execute "normal! g`\"zz" | endif]],
  desc = "Restore cursor position to last known position on read.",
  group = group,
  pattern = "*",
})

group = augroup("terminal_config", { clear = true })
autocmd("TermOpen", {
  command = [[setlocal statusline=%{b:term_title}]],
  group = group,
  pattern = "*",
})
autocmd("TermOpen", {
  command = [[setlocal nonumber]],
  group = group,
  pattern = "*",
})
autocmd("TermClose", {
  callback = function(args)
    if vim.v.event.status == 0 and vim.api.nvim_buf_is_valid(args.buf) then
      vim.api.nvim_buf_delete(args.buf, { force = true })
    end
  end,
  group = group,
  pattern = "*",
})

group = augroup("lsp_nonfile_detach", { clear = true })
autocmd("LspAttach", {
  callback = function(args)
    if vim.api.nvim_buf_get_name(args.buf):match "^%a+://" then
      vim.schedule(function() vim.lsp.buf_detach_client(args.buf, args.data.client_id) end)
    end
  end,
  desc = "Detach LSP from non-file URI buffers (gitsigns://, etc.).",
  group = group,
})

group = augroup("ftdetect_general", { clear = true })
autocmd({ "BufRead", "BufNewFile" }, {
  command = [[set filetype=yaml]],
  group = group,
  pattern = "*.fdoc",
})
autocmd({ "BufRead", "BufNewFile" }, {
  command = [[set filetype=markdown]],
  group = group,
  pattern = "*.md",
})
autocmd({ "BufRead", "BufNewFile" }, {
  command = [[set spell]],
  group = group,
  pattern = "*.md",
})
autocmd({ "BufRead", "BufNewFile" }, {
  command = [[set filetype=gitconfig]],
  group = group,
  pattern = "gitconfig",
})
