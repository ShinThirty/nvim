local api = vim.api

local function map(mode, lhs, rhs, opts)
  local options = { noremap = true }
  if opts then options = vim.tbl_extend("force", options, opts) end
  api.nvim_set_keymap(mode, lhs, rhs, options)
end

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
metals_config.capabilities = require("cmp_nvim_lsp").default_capabilities()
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
  map("n", "<leader>mtc", [[<cmd>lua require("metals").commands()<CR>]])
  map("n", "<leader>mtr", [[<cmd>lua require("metals.tvp").reveal_in_tree()<CR>]])
  map("n", "<leader>mtt", [[<cmd>lua require("metals.tvp").toggle_tree_view()<CR>]])

  require("nvim-navic").attach(client, bufnr)
  metals.setup_dap()
end

-- Autocmd that will actually be in charging of starting the whole thing
local nvim_metals_group = api.nvim_create_augroup("nvim-metals", { clear = true })
api.nvim_create_autocmd("FileType", {
  pattern = { "scala", "sbt" },
  callback = function() metals.initialize_or_attach(metals_config) end,
  group = nvim_metals_group,
})
