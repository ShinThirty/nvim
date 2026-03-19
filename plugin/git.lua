-- Open diffs in a new tab
vim.api.nvim_create_user_command("Gdiff", function(opts)
  vim.cmd("tabedit % | Gvdiffsplit " .. opts.args)
end, { nargs = "*" })
vim.api.nvim_create_user_command("GdiffUpstream", function()
  local base = vim.fn.system("git merge-base HEAD $REVIEW_UPSTREAM"):gsub("%s+$", "")
  vim.cmd("tabedit % | Gdiffsplit " .. base)
end, { nargs = 0 })

-- Git status
vim.keymap.set("n", "<leader>Gs", "<cmd>Git<CR>", { silent = true })

-- Load file snapshots from previous revisions into a loclist
vim.keymap.set("n", "<leader>Gh", "<cmd>0Gclog<CR>", { silent = true })
vim.keymap.set("v", "<leader>Gh", ":Gclog<CR>", { silent = true })

-- Return to working tree version
vim.keymap.set("n", "<leader>Ge", "<cmd>Gedit<CR>", { silent = true })

-- Git blame
vim.keymap.set("n", "<leader>Gb", "<cmd>Git blame<CR>", { silent = true })

-- Diff (vs working tree, vs ancestor commit, vs HEAD)
vim.keymap.set("n", "<leader>Gdw", "<cmd>Gdiff<CR>", { silent = true })
vim.keymap.set("n", "<leader>Gd~", "<cmd>Gdiff !~<CR>", { silent = true })
vim.keymap.set("n", "<leader>Gdh", "<cmd>Gdiff HEAD<CR>", { silent = true })

-- Undo changes in working tree
vim.keymap.set("n", "<leader>Gu", "<cmd>Gread<CR>", { silent = true })

-- Fugitive helpers
local function get_fugitive_status_window()
  for winnr = 1, vim.fn.winnr("$") do
    if vim.fn.getbufvar(vim.fn.winbufnr(winnr), "fugitive_type") == "index" then
      return winnr
    end
  end
  return -1
end

local function on_status_buffer_enter_or_leave(is_enter)
  local fug_winnr = get_fugitive_status_window()
  if fug_winnr == -1 then return end
  if is_enter then
    vim.cmd(fug_winnr .. " wincmd w")
    vim.cmd("wincmd =")
  elseif vim.fn.winnr("$") > 1 then
    vim.cmd(fug_winnr .. " wincmd w")
    vim.cmd("resize 0")
    vim.cmd("wincmd p")
  end
end

local aug_git = vim.api.nvim_create_augroup("aug_git_integration", { clear = true })

-- Show Fugitive status in separate tab
vim.api.nvim_create_autocmd("BufEnter", {
  group = aug_git,
  pattern = "*/.git/index",
  callback = function()
    if not vim.b.created and (vim.b.fugitive_type or "") == "index" then
      vim.b.created = true
      vim.cmd("wincmd T")
    end
  end,
})

-- Collapse/expand status window on enter/leave
vim.api.nvim_create_autocmd("BufLeave", {
  group = aug_git,
  pattern = "*/.git/index",
  callback = function() on_status_buffer_enter_or_leave(false) end,
})
vim.api.nvim_create_autocmd("BufEnter", {
  group = aug_git,
  pattern = "*/.git/index",
  callback = function() on_status_buffer_enter_or_leave(true) end,
})

-- Delete fugitive buffers automatically
vim.api.nvim_create_autocmd("BufReadPost", {
  group = aug_git,
  pattern = "fugitive://*",
  callback = function() vim.bo.bufhidden = "wipe" end,
})
