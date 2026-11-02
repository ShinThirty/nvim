vim.keymap.set("n", "<F5>", [[<cmd>lua require"dap".continue()<CR>]])
vim.keymap.set("n", "<F6>", [[<cmd>lua require"goto-breakpoints".next()<CR>]])
vim.keymap.set("n", "<F7>", [[<cmd>lua require"goto-breakpoints".prev()<CR>]])
vim.keymap.set("n", "<F8>", [[<cmd>lua require"dap".step_over()<CR>]])
vim.keymap.set("n", "<F9>", [[<cmd>lua require"dap".step_into()<CR>]])
vim.keymap.set("n", "<F10>", [[<cmd>lua require"dap".step_out()<CR>]])
vim.keymap.set("n", "<leader>b", [[<cmd>lua require"dap".toggle_breakpoint()<CR>]])
vim.keymap.set("n", "<leader>B", [[<Cmd>lua require"dap".set_breakpoint(vim.fn.input("Breakpoint condition: "))<CR>]])
vim.keymap.set(
  "n",
  "<leader><leader>b",
  [[<Cmd>lua require"dap".set_breakpoint(nil, nil, vim.fn.input("Log point message: "))<CR>]]
)
vim.keymap.set("n", "<leader><leader>dr", [[<cmd>lua require"dap".repl.toggle()<CR>]])
vim.keymap.set("n", "<leader><leader>dl", [[<cmd>lua require"dap".run_last()<CR>]])
vim.keymap.set("n", "<leader><leader>dK", [[<cmd>lua require"dap.ui.widgets".hover()<CR>]])
-- Go (nvim-dap-go): the test under the cursor, or the last one again
vim.keymap.set("n", "<leader><leader>dt", [[<cmd>lua require"dap-go".debug_test()<CR>]])
vim.keymap.set("n", "<leader><leader>dT", [[<cmd>lua require"dap-go".debug_last_test()<CR>]])
