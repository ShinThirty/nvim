local lspconfig_utils = require "user.plugins.config.lspconfig.utils"

----------------------------------
-- LSP Setup ---------------------
----------------------------------
local metals = require "metals"
local metals_config = metals.bare_config()
metals_config.settings = {
  showImplicitArguments = true,
  excludedPackages = { "akka.actor.typed.javadsl", "com.github.swagger.akka.javadsl" },
}
-- metals_config.init_options.statusBarProvider = "on"
metals_config.capabilities = lspconfig_utils.capabilities
-- Debug settings
local dap = require "dap"
dap.configurations.scala = {
  {
    type = "scala",
    request = "launch",
    name = "Run Or Test Target",
    metals = {
      runType = "runOrTestFile",
    },
  },
  {
    type = "scala",
    request = "launch",
    name = "Test Target",
    metals = {
      runType = "testTarget",
    },
  },
}
metals_config.tvp = {
  panel_alignment = "right",
  icons = {
    enabled = true,
  },
}
metals_config.on_attach = function(client, bufnr)
  ----------------------------------
  -- Metals specific key bindings --
  ----------------------------------
  vim.keymap.set("n", "<leader>mtc", [[<cmd>lua require("metals").commands()<CR>]])
  vim.keymap.set("n", "<leader>mtr", [[<cmd>lua require("metals.tvp").reveal_in_tree()<CR>]])
  vim.keymap.set("n", "<leader>mtt", [[<cmd>lua require("metals.tvp").toggle_tree_view()<CR>]])

  metals.setup_dap()
  lspconfig_utils.on_attach(client, bufnr)
end

-- Autocmd that will actually be in charging of starting the whole thing

local nvim_metals_group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "scala", "sbt" },
  callback = function() metals.initialize_or_attach(metals_config) end,
  group = nvim_metals_group,
})
