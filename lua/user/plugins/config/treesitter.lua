-- Parser install via tree-sitter-manager (replaces archived nvim-treesitter)
require("tree-sitter-manager").setup {
  ensure_installed = { "lua", "vim", "vimdoc" }, -- core: nvim config + :help
  auto_install = true, -- install other parsers on first FileType (async)
  highlight = false, -- attached via the autocmd below so we can size-guard
}

-- Keep installed parsers up to date when the plugin bumps grammar revisions
require("user.plugins.config.tsm-autoupdate").setup()

-- Built-in treesitter highlighting (nvim 0.12+) with size guard
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(args)
    local max_filesize = 100 * 1024 -- 100 KB
    local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
    if ok and stats and stats.size > max_filesize then return end
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Treesitter context
require("treesitter-context").setup()

-- Textobjects
require("nvim-treesitter-textobjects").setup {
  select = {
    lookahead = true,
    selection_modes = {
      ["@block.outer"] = "<c-v>",
      ["@block.inner"] = "<c-v>",
      ["@function.outer"] = "V",
      ["@function.inner"] = "V",
      ["@class.outer"] = "<c-v>",
      ["@class.inner"] = "<c-v>",
    },
  },
  move = {
    set_jumps = true,
  },
}

-- Textobject selection keymaps
local ts_select = require("nvim-treesitter-textobjects.select").select_textobject
local select_keymaps = {
  ["af"] = { "@function.outer", "around function" },
  ["if"] = { "@function.inner", "inner function" },
  ["ac"] = { "@class.outer", "around class" },
  ["ic"] = { "@class.inner", "inner class" },
  ["ab"] = { "@block.outer", "around block" },
  ["ib"] = { "@block.inner", "inner block" },
  ["al"] = { "@loop.outer", "around loop" },
  ["il"] = { "@loop.inner", "inner loop" },
  ["ao"] = { "@conditional.outer", "around conditional" },
  ["io"] = { "@conditional.inner", "inner conditional" },
  ["aA"] = { "@parameter.outer", "around argument" },
  ["iA"] = { "@parameter.inner", "inner argument" },
  ["aK"] = { "@call.outer", "around call" },
  ["iK"] = { "@call.inner", "inner call" },
  ["aO"] = { "@comment.outer", "around comment" },
  ["at"] = { "@attribute.outer", "around attribute" },
  ["it"] = { "@attribute.inner", "inner attribute" },
}

for key, val in pairs(select_keymaps) do
  vim.keymap.set({ "x", "o" }, key, function() ts_select(val[1]) end, { desc = val[2] })
end

-- Move keymaps
local move = require "nvim-treesitter-textobjects.move"
local move_keymaps = {
  ["]m"] = { move.goto_next_start, "@function.outer", "Next function start" },
  ["]M"] = { move.goto_next_end, "@function.outer", "Next function end" },
  ["]]"] = { move.goto_next_start, "@class.outer", "Next class start" },
  ["]["] = { move.goto_next_end, "@class.outer", "Next class end" },
  ["[m"] = { move.goto_previous_start, "@function.outer", "Prev function start" },
  ["[M"] = { move.goto_previous_end, "@function.outer", "Prev function end" },
  ["[["] = { move.goto_previous_start, "@class.outer", "Prev class start" },
  ["[]"] = { move.goto_previous_end, "@class.outer", "Prev class end" },
}

for key, val in pairs(move_keymaps) do
  vim.keymap.set({ "n", "x", "o" }, key, function() val[1](val[2]) end, { desc = val[3] })
end

-- Swap keymaps
local swap = require "nvim-treesitter-textobjects.swap"
vim.keymap.set("n", "<leader>ma", function() swap.swap_next "@parameter.outer" end, { desc = "Swap next argument" })
vim.keymap.set("n", "<leader>mf", function() swap.swap_next "@function.outer" end, { desc = "Swap next function" })
vim.keymap.set("n", "<leader>mc", function() swap.swap_next "@class.outer" end, { desc = "Swap next class" })
vim.keymap.set("n", "<leader>MA", function() swap.swap_previous "@parameter.outer" end, { desc = "Swap prev argument" })
vim.keymap.set("n", "<leader>MF", function() swap.swap_previous "@function.outer" end, { desc = "Swap prev function" })
vim.keymap.set("n", "<leader>MC", function() swap.swap_previous "@class.outer" end, { desc = "Swap prev class" })
