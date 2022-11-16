require("mini.trailspace").setup {}

vim.api.nvim_create_user_command(
  "StripWhitespace",
  "lua MiniTrailspace.trim()",
  { desc = "Remove trailing whitespaces" }
)
vim.api.nvim_create_user_command(
  "StripLastLines",
  "lua MiniTrailspace.trim_last_lines()",
  { desc = "Remove trailing empty lines" }
)
