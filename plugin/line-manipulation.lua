local function split_line()
  vim.cmd [[exe "normal! i\<CR>\<ESC>"]]
  vim.cmd [[normal! mw]]
  local saved_search = vim.fn.getreg("/")
  vim.cmd [[silent! -1 s/\v +$//]]
  vim.cmd [[nohlsearch]]
  vim.fn.setreg("/", saved_search)
  vim.cmd [[normal! `w]]
end

vim.keymap.set("n", "M", split_line, { silent = true })
