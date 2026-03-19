vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.gdefault = true

-- Toggle search highlighting
vim.keymap.set("n", "<leader>th", "<cmd>set hlsearch!<CR>", { silent = true })

-- Shortcuts for substitute
vim.keymap.set("n", "<C-s>", ":%s/")
vim.keymap.set("v", "<C-s>", ":s/")

-- Grep backend
if vim.fn.executable("rg") == 1 then
  vim.opt.grepprg = "rg --vimgrep --no-heading --smart-case --hidden --follow"
  vim.opt.grepformat = "%f:%l:%c:%m"
else
  vim.opt.grepprg = "grep -n --with-filename -I -R"
  vim.opt.grepformat = "%f:%l:%m"
end

-- Search TODOs project-wide or in current buffer
vim.api.nvim_create_user_command("Todos", function()
  vim.cmd [[silent grep --word-regexp -e 'TODO' -e 'FIXME' -e 'BUG' | redraw!]]
end, {})
vim.api.nvim_create_user_command("BTodos", function()
  vim.cmd [[silent grep --word-regexp -e 'TODO' -e 'FIXME' -e 'BUG' % | redraw!]]
end, {})

-- Get back to the location before the search started
vim.keymap.set("n", "<leader>?", "`G")

local function print_search_total_count()
  local search_dir = vim.v.searchforward == 1 and "/" or "?"
  local pos = vim.fn.getpos(".")
  local saved_marks = { vim.fn.getpos("'["), vim.fn.getpos("']") }

  local ok, output = pcall(function()
    local result = vim.fn.execute([[keepjumps %s///gne]])
    return result
  end)

  local match_count = 0
  if ok then
    match_count = tonumber(output:match("%d+")) or 0
  end

  vim.fn.setpos("'[", saved_marks[1])
  vim.fn.setpos("']", saved_marks[2])
  vim.fn.setpos(".", pos)

  local msg = match_count .. " matches for " .. search_dir .. vim.fn.getreg("/")
  vim.cmd("redraw")
  print(msg)
end

-- Print total search matches count
vim.keymap.set("n", "g?", print_search_total_count, { silent = true })

local function on_search_completed()
  if vim.tbl_contains(vim.opt.foldopen:get(), "search") then
    vim.cmd("normal! zv")
  end
  vim.cmd("normal! zz")
  print_search_total_count()
end

local aug_search = vim.api.nvim_create_augroup("aug_search", { clear = true })

vim.api.nvim_create_autocmd("CmdlineEnter", {
  group = aug_search,
  pattern = { "/", "\\?" },
  callback = function()
    vim.keymap.set("c", "<CR>", function()
      local cmdtype = vim.fn.getcmdtype()
      if cmdtype == "/" or cmdtype == "?" then
        return "<CR><Cmd>lua _G._on_search_completed()<CR>"
      end
      return "<CR>"
    end, { expr = true })
  end,
})

vim.api.nvim_create_autocmd("CmdlineLeave", {
  group = aug_search,
  pattern = { "/", "\\?" },
  callback = function()
    pcall(vim.keymap.del, "c", "<CR>")
  end,
})

vim.api.nvim_create_autocmd("CmdwinEnter", {
  group = aug_search,
  callback = function()
    local cmdtype = vim.fn.getcmdwintype()
    if cmdtype == "/" or cmdtype == "?" then
      vim.keymap.set("n", "<CR>", "<CR><Cmd>lua _G._on_search_completed()<CR>", { buffer = true, silent = true })
    end
  end,
})

_G._on_search_completed = on_search_completed
