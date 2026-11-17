-- Added to the defaults (linematch, inline:char, closeoff and indent-heuristic among them)
vim.opt.diffopt:append { "vertical", "context:5", "foldcolumn:1", "algorithm:patience" }

if vim.opt.diff:get() then
  vim.g.is_started_as_vim_diff = 1
end

-- Change :diffsplit to open diff in new tab
vim.cmd [[cnoreabbrev <expr> diffsplit getcmdtype() == ":" && getcmdline() == 'diffsplit' ? 'tab split \| diffsplit' : 'diffsplit']]

vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter" }, {
  group = vim.api.nvim_create_augroup("aug_diffs", { clear = true }),
  callback = function()
    if not vim.w._vsc_conflict_marker_match then
      vim.w._vsc_conflict_marker_match = vim.fn.matchadd("ErrorMsg", [[^\(<\|=\||\|>\)\{7\}\([^=].\+\)\?$]])
    end
  end,
})
