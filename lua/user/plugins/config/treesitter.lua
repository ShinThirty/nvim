require("nvim-treesitter.configs").setup {
  -- A list of parser names, or "all"
  ensure_installed = require("user.globals").parsers,
  sync_install = true,
  auto_install = true,
  ignore_install = {},
  highlight = {
    -- `false` will disable the whole extension
    enable = true,

    -- Use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
    disable = function(_, buf)
      local max_filesize = 100 * 1024 -- 100 KB
      local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      if ok and stats and stats.size > max_filesize then return true end
    end,

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    additional_vim_regex_highlighting = false,
  },
  incremental_selection = {
    enable = true,
  },
  indent = {
    enable = true,
  },
  autotag = {
    enable = true,
  },
  textobjects = {
    select = {
      enable = true,

      -- Automatically jump forward to textobj, similar to targets.vim
      lookahead = true,

      keymaps = {
        -- Functions (most common)
        ["af"] = { query = "@function.outer", desc = "around function" },
        ["if"] = { query = "@function.inner", desc = "inner function" },

        -- Classes
        ["ac"] = { query = "@class.outer", desc = "around class" },
        ["ic"] = { query = "@class.inner", desc = "inner class" },

        -- Blocks
        ["ab"] = { query = "@block.outer", desc = "around block" },
        ["ib"] = { query = "@block.inner", desc = "inner block" },

        -- Loops
        ["al"] = { query = "@loop.outer", desc = "around loop" },
        ["il"] = { query = "@loop.inner", desc = "inner loop" },

        -- Conditionals (use 'o' for cOndition)
        ["ao"] = { query = "@conditional.outer", desc = "around conditional" },
        ["io"] = { query = "@conditional.inner", desc = "inner conditional" },

        -- Parameters/Arguments (use capital A)
        ["aA"] = { query = "@parameter.outer", desc = "around argument" },
        ["iA"] = { query = "@parameter.inner", desc = "inner argument" },

        -- Calls (use capital K for Kall)
        ["aK"] = { query = "@call.outer", desc = "around call" },
        ["iK"] = { query = "@call.inner", desc = "inner call" },

        -- Comments (use capital O)
        ["aO"] = { query = "@comment.outer", desc = "around comment" },

        -- Attributes (use 't' for aTtribute)
        ["at"] = { query = "@attribute.outer", desc = "around attribute" },
        ["it"] = { query = "@attribute.inner", desc = "inner attribute" },
      },
      selection_modes = {
        ["@block.outer"] = "<c-v>", -- blockwise
        ["@block.inner"] = "<c-v>", -- blockwise
        ["@function.outer"] = "V", -- linewise
        ["@function.inner"] = "V", -- linewise
        ["@class.outer"] = "<c-v>", -- blockwise
        ["@class.inner"] = "<c-v>", -- blockwise
      },
    },
    swap = {
      enable = true,
      swap_next = {
        ["<leader>ma"] = "@parameter.outer",
        ["<leader>mf"] = "@function.outer",
        ["<leader>mc"] = "@class.outer",
      },
      swap_previous = {
        ["<leader>MA"] = "@parameter.outer",
        ["<leader>MF"] = "@function.outer",
        ["<leader>MC"] = "@class.outer",
      },
    },
    move = {
      enable = true,
      set_jumps = true, -- whether to set jumps in the jumplist
      goto_next_start = {
        ["]m"] = "@function.outer",
        ["]]"] = "@class.outer",
      },
      goto_next_end = {
        ["]M"] = "@function.outer",
        ["]["] = "@class.outer",
      },
      goto_previous_start = {
        ["[m"] = "@function.outer",
        ["[["] = "@class.outer",
      },
      goto_previous_end = {
        ["[M"] = "@function.outer",
        ["[]"] = "@class.outer",
      },
    },
    lsp_interop = {
      enable = true,
      border = "rounded",
      peek_definition_code = {
        ["<leader>pfun"] = "@function.outer",
        ["<leader>pcls"] = "@class.outer",
      },
    },
  },
}

require("nvim-treesitter.install").prefer_git = false
require("treesitter-context").setup()
