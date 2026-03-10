local function is_qf_open()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 and win.loclist == 0 then return true end
  end
  return false
end

local function is_loc_open()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 and win.loclist == 1 then return true end
  end
  return false
end

-- Toggle quickfix
vim.keymap.set("n", "<leader>tq", function()
  if is_qf_open() then
    vim.cmd "cclose"
  else
    vim.cmd "copen 10"
  end
end, { silent = true })

-- Toggle location list
vim.keymap.set("n", "<leader>tl", function()
  if is_loc_open() then
    vim.cmd "lclose"
  else
    local ok = pcall(vim.cmd, "lopen 10")
    if not ok then vim.notify("No location list", vim.log.levels.WARN) end
  end
end, { silent = true })

local aug = vim.api.nvim_create_augroup("aug_quickfix_list", { clear = true })

-- Remove line from qf/loc list with dd
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  group = aug,
  callback = function()
    vim.keymap.set("n", "dd", function()
      local cur = vim.fn.line "."
      if is_loc_open() then
        local items = vim.fn.getloclist(0)
        table.remove(items, cur)
        vim.fn.setloclist(0, items, "r")
        vim.cmd "lclose | lwindow"
        pcall(vim.cmd, "ll " .. math.min(cur, #items))
      else
        local items = vim.fn.getqflist()
        table.remove(items, cur)
        vim.fn.setqflist(items, "r")
        vim.cmd "cclose | cwindow"
        pcall(vim.cmd, "cc " .. math.min(cur, #items))
      end
    end, { silent = true, buffer = true })
  end,
})

-- Open fold and recenter screen on <Enter>
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  group = aug,
  callback = function() vim.keymap.set("n", "<CR>", "<CR>zvzz", { silent = true, buffer = true, remap = true }) end,
})
