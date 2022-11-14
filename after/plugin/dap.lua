local utils = require "shinthirty.utils"
local map = utils.map

map("n", "<F5>", [[<cmd>lua require"dap".continue()<CR>]])
map("n", "<F6>", [[<cmd>lua require"goto-breakpoints".next()<CR>]])
map("n", "<F7>", [[<cmd>lua require"goto-breakpoints".prev()<CR>]])
map("n", "<F10>", [[<cmd>lua require"dap".step_over()<CR>]])
map("n", "<F11>", [[<cmd>lua require"dap".step_into()<CR>]])
map("n", "<F12>", [[<cmd>lua require"dap".step_out()<CR>]])
map("n", "<leader>b", [[<cmd>lua require"dap".toggle_breakpoint()<CR>]])
map("n", "<leader>B", [[<Cmd>lua require"dap".set_breakpoint(vim.fn.input("Breakpoint condition: "))<CR>]])
map(
  "n",
  "<leader><leader>b",
  [[<Cmd>lua require"dap".set_breakpoint(nil, nil, vim.fn.input("Log point message: "))<CR>]]
)
map("n", "<leader><leader>dr", [[<cmd>lua require"dap".repl.toggle()<CR>]])
map("n", "<leader><leader>dl", [[<cmd>lua require"dap".run_last()<CR>]])
map("n", "<leader><leader>dK", [[<cmd>lua require"dap.ui.widgets".hover()<CR>]])

require("nvim-dap-virtual-text").setup {}
