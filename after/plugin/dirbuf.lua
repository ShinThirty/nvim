require("dirbuf").setup {
  write_cmd = "DirbufSync -confirm",
}

vim.api.nvim_create_user_command("Explore", "Dirbuf", {})
vim.api.nvim_create_user_command("Sexplore", "belowright split | silent Dirbuf", {})
vim.api.nvim_create_user_command("Vexplore", "leftabove vsplit | silent Dirbuf", {})
