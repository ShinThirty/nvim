local M = {}

M.parameter = function() vim.g.vim_textobj_parameter_mapping = "a" end

M.pastedtext = function() vim.g.pastedtext_select_key = "iP" end

M.sentence = function()
  local groupId = vim.api.nvim_create_augroup("textobj_sentence", {})
  vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "textile" },
    callback = vim.fn["textobj#sentence#init"],
    group = groupId,
  })
end

M.quote = function()
  local groupId = vim.api.nvim_create_augroup("textobj_quote", {})
  vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "textile", "text" },
    callback = function() vim.fn["textobj#quote#init"] { educate = 0 } end,
    group = groupId,
  })

  vim.keymap.set({ "n", "x" }, "<leader>qc", "<Plug>ReplaceWithCurly", { remap = true })
  vim.keymap.set({ "n", "x" }, "<leader>qs", "<Plug>ReplaceWithStraight", { remap = true })
  vim.keymap.set({ "n", "x" }, "<leader>Sq", "<Plug>SurroundWithDouble", { remap = true })
  vim.keymap.set({ "n", "x" }, "<leader>SQ", "<Plug>SurroundWithSingle", { remap = true })
end

return M
