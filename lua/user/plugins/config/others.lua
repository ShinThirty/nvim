-- Contains configs for plugins
local M = {}

M.comment = function()
  require("Comment").setup {
    pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
  }
end

M.fastfold = function()
  vim.g.fastfold_savehook = 0
  vim.g.fastfold_fold_command_suffixes = { "x", "X" }
  vim.g.fastfold_fold_movement_commands = { "]z", "[z", "zj", "zk" }
end

M.lsp_signature = function()
  require("lsp_signature").setup {
    bind = true,
    hint_enable = false,
    hint_prefix = "",
    floating_window = true,
    hi_parameter = "ThemerHeadingH1",
    extra_trigger_chars = { "(", "," },
    handler_opts = {
      border = "single",
    },
  }
end

M.session = function()
  local path = require "plenary.path"
  require("session_manager").setup {
    sessions_dir = path:new(vim.fn.stdpath "data", "sessions"),
    path_replacer = "__",
    colon_replacer = "++",
    autoload_mode = require("session_manager.config").AutoloadMode.Disabled,
    autosave_last_session = false,
    autosave_ignore_not_normal = true,
    autosave_only_in_session = true,
  }
end

M.luasnip = function() require("luasnip.loaders.from_vscode").lazy_load() end

M.haskell_snippets = function()
  local ls = require "luasnip"
  local haskell_snippets = require("haskell-snippets").all
  ls.add_snippets("haskell", haskell_snippets, { key = "haskell" })
end

M.telescope_hoogle = function()
  local telescope = require "telescope"
  telescope.load_extension "hoogle"
end

M.neogen = function() require("neogen").setup { enabled = true } end

M.oil = function()
  local oil = require "oil"
  oil.setup()
  vim.keymap.set("n", "-", oil.open, { desc = "Open parent directory" })
end

M.refactoring = function()
  vim.api.nvim_create_user_command(
    "ExtractFunction",
    function() require("refactoring").refactor "Extract Function" end,
    {
      force = true,
      range = true,
    }
  )
  vim.api.nvim_create_user_command(
    "ExtractVariable",
    function() require("refactoring").refactor "Extract Variable" end,
    {
      force = true,
      range = true,
    }
  )
  vim.api.nvim_create_user_command(
    "ExtractFunctionToFile",
    function() require("refactoring").refactor "Extract Function To File" end,
    {
      force = true,
      range = true,
    }
  )
end

M.illuminate = function()
  require("illuminate").configure {
    -- filetypes_denylist: filetypes to not illuminate, this overrides filetypes_allowlist
    filetypes_denylist = {
      "alpha",
      "dirvish",
      "fugitive",
      "help",
      "undotree",
      "oil",
    },
  }
end

M.outline = function()
  vim.keymap.set("n", "<leader>]", "<cmd>Outline<CR>", { desc = "Toggle Outline" })
  require("outline").setup()
end

M.clever_f = function()
  -- Add highlighting for f/t searches
  -- Uses f/t to advance to next match instead of using ';' and ','
  vim.g.clever_f_ignore_case = 1
  vim.g.clever_f_smart_case = 1

  -- Use same highlighting group as a normal search
  vim.g.clever_f_mark_char_color = "IncSearch"

  -- Use ; character as a placeholder for any sign characters
  vim.g.clever_f_chars_match_any_signs = ";"

  -- Always want to search forward with f and always want to search backward with F
  vim.g.clever_f_fix_key_direction = 1
end

M.undotree = function() vim.keymap.set("n", "<leader>[", vim.cmd["UndotreeToggle"], { silent = true }) end

M.zen_mode = function()
  vim.keymap.set("n", "<leader><leader>z", vim.cmd["ZenMode"], { silent = true })
  require("zen-mode").setup()
end

-- vim-rooter changes the working directory to the project root when you open a file or directory.
M.vimrooter = function()
  -- Apply 'change dir to project root' behavior for all files
  vim.g.rooter_targets = "*"

  -- Project root is indicated by .git repo root
  vim.g.rooter_patterns = { ".git" }

  -- Change directory for a single buffer
  vim.g.rooter_cd_cmd = "lcd"

  -- Do not echo when directory is changed
  vim.g.rooter_silent_chdir = 1
end

return M
