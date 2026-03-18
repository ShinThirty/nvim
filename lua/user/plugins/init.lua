local lazypath = require("user.globals").lazy_path .. "/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  }
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
  -- ------------------------------- Themes ------------------------------- --
  {
    "luisiacc/gruvbox-baby",
    lazy = false,
    priority = 1000,
    config = function() require "user.plugins.config.colorscheme" end,
  },

  -- -------------------------------- Looks ------------------------------- --
  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-context",
      "nvim-treesitter/nvim-treesitter-textobjects",
      "windwp/nvim-ts-autotag",
    },
    config = function() require "user.plugins.config.treesitter" end,
    build = ":TSUpdate",
  },
  {
    "Wansmer/treesj",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function() require "user.plugins.config.treesj" end,
    keys = { "<leader>j", "<leader>jj", "<leader>js" },
  },
  {
    "echasnovski/mini.icons",
    version = "*",
    lazy = false,
    config = function()
      require("mini.icons").setup()
      MiniIcons.mock_nvim_web_devicons()
    end,
  },
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
      filetypes = {
        "*",
        "!lazy",
        "!mason",
      },
      options = {
        parsers = {
          css = true,
          hex = {
            enable = true,
          },
          names = true,
        },
        display = {
          mode = "background",
        },
      },
    },
  },
  {
    "kevinhwang91/nvim-hlslens",
    keys = { "n", "N", "*", "#", "g*", "g#" },
    config = function() require "user.plugins.config.hlslens" end,
  },
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 1000,
    config = function() require "user.plugins.config.snacks" end,
  },
  {
    "mbbill/undotree",
    config = function() require("user.plugins.config.others").undotree() end,
    cmd = "UndotreeToggle",
    keys = "<leader>[",
  },
  {
    "sindrets/diffview.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    cmd = { "DiffviewFileHistory", "DiffviewOpen" },
  },
  "HiPhish/rainbow-delimiters.nvim",

  -- --------------------------------- LSP -------------------------------- --
  {
    "neovim/nvim-lspconfig",
    config = function() require "user.plugins.config.lspconfig" end,
    dependencies = {
      {
        "mason-org/mason.nvim",
        opts = {},
      },
      {
        "mason-org/mason-lspconfig.nvim",
        opts = {
          ensure_installed = require("user.globals").servers,
          automatic_enable = true,
        },
      },
      {
        "b0o/schemastore.nvim",
        event = "VeryLazy",
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = function()
      local globals = require "user.globals"
      local tools = {}
      vim.list_extend(tools, globals.formatters)
      vim.list_extend(tools, globals.linters)
      return { ensure_installed = tools }
    end,
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {},
  },
  -- Formatting
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function() require "user.plugins.config.conform" end,
  },
  -- Linting
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function() require "user.plugins.config.nvim-lint" end,
  },
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    init = function() require("user.plugins.config.others").refactoring() end,
  },
  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function() require "user.plugins.config.go" end,
    ft = { "go", "gomod" },
    cond = not IS_WINDOWS,
  },
  {
    "mrcjkb/haskell-tools.nvim",
    version = "^7",
    config = function() require "user.plugins.config.haskell-tools" end,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
    cond = not IS_WINDOWS,
  },
  {
    "mrcjkb/haskell-snippets.nvim",
    config = function() require("user.plugins.config.others").haskell_snippets() end,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
    cond = not IS_WINDOWS,
  },
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    opts = {},
    cond = not IS_WINDOWS,
  },

  -- --------------------------------- DAP -------------------------------- --
  {
    "mfussenegger/nvim-dap",
    config = function() require "user.plugins.config.dap" end,
    dependencies = "ofirgall/goto-breakpoints.nvim",
    keys = {
      "<F5>",
      "<leader>b",
      "<leader>B",
      "<leader><leader>b",
      "<leader><leader>dr",
      "<leader><leader>dl",
      "<leader><leader>dK",
      "<F6>",
      "<F7>",
      "<F8>",
      "<F9>",
      "<F10>",
    },
    cond = not IS_WINDOWS,
  },
  {
    "theHamsta/nvim-dap-virtual-text",
    config = true,
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-treesitter/nvim-treesitter",
    },
    cond = not IS_WINDOWS,
  },

  -- ----------------------------- Completion ----------------------------- --
  {
    "L3MON4D3/LuaSnip",
    config = function() require("user.plugins.config.others").luasnip() end,
    event = "VeryLazy",
    build = not IS_WINDOWS and "make install_jsregexp" or nil,
  },
  {
    "rafamadriz/friendly-snippets",
    event = "VeryLazy",
  },
  {
    "saghen/blink.cmp",
    version = "*",
    event = { "InsertEnter", "CmdlineEnter" },
    config = function() require "user.plugins.config.blink" end,
  },
  {
    "echasnovski/mini.pairs",
    version = "*",
    event = "InsertEnter",
    config = function() require("mini.pairs").setup() end,
  },

  -- ------------------------------ Features ------------------------------ --
  {
    "dstein64/vim-startuptime",
    config = function()
      vim.g.startuptime_tries = 5
      vim.g.startuptime_event_width = 50
    end,
    cmd = "StartupTime",
  },
  {
    "danymat/neogen",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function() require("user.plugins.config.others").neogen() end,
    cmd = "Neogen",
  },
  {
    "stevearc/oil.nvim",
    config = function() require("user.plugins.config.others").oil() end,
  },
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {
      dir = vim.fn.stdpath "data" .. "/sessions/",
      options = { "buffers", "curdir", "tabpages", "winsize" },
    },
    keys = {
      { "<leader>Ss", function() require("persistence").save() end, desc = "Save session" },
      { "<leader>Sl", function() require("persistence").load() end, desc = "Load session" },
      { "<leader>SL", function() require("persistence").load { last = true } end, desc = "Load last session" },
    },
  },
  {
    "echasnovski/mini.surround",
    version = "*",
    keys = { "sa", "sd", "sr", "sf", "sF", "sh", "sn" },
    config = function()
      require("mini.surround").setup {
        highlight_duration = 500,
        mappings = {
          add = "sa", -- Add surrounding in Normal and Visual modes
          delete = "sd", -- Delete surrounding
          find = "sf", -- Find surrounding (to the right)
          find_left = "sF", -- Find surrounding (to the left)
          highlight = "sh", -- Highlight surrounding
          replace = "sr", -- Replace surrounding
          update_n_lines = "sn", -- Update `n_lines`
        },
      }
    end,
  },
  {
    "folke/which-key.nvim",
    config = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
      require "user.plugins.config.which-key"
    end,
  },
  {
    "echasnovski/mini.ai",
    version = "*",
    event = "VeryLazy",
    config = function() require "user.plugins.config.mini_ai" end,
  },

  -- ------------------------- Buffer, Statusline ------------------------- --
  {
    "lewis6991/gitsigns.nvim",
    config = function() require "user.plugins.config.gitsigns" end,
  },
  {
    "nvim-lualine/lualine.nvim",
    config = function() require "user.plugins.config.lualine" end,
    dependencies = { "echasnovski/mini.icons" },
  },
  "SmiteshP/nvim-navic",

  -- --------------------------------- QOL -------------------------------- --
  "tpope/vim-abolish",
  "tpope/vim-capslock",
  "tpope/vim-characterize",
  "tpope/vim-eunuch",
  "tpope/vim-fugitive",
  {
    "akinsho/git-conflict.nvim",
    version = "*",
    config = true,
  },
  "tpope/vim-speeddating",
  {
    "echasnovski/mini.bracketed",
    version = "*",
    event = "VeryLazy",
    opts = {
      -- Disable suffixes that conflict with existing mappings
      comment = { suffix = "" }, -- [c/]c used by gitsigns (git hunks)
      diagnostic = { suffix = "" }, -- [d/]d used by lspconfig
      treesitter = { suffix = "" }, -- [t/]t not needed, treesitter-textobjects handles this
    },
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {
      modes = {
        search = { enabled = false },
        char = {
          enabled = true,
          jump_labels = true,
        },
      },
    },
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>dd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
      { "<leader>da", "<cmd>Trouble diagnostics toggle<cr>", desc = "All diagnostics" },
      { "<leader>]", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Toggle symbols outline" },
      { "<leader>lr", "<cmd>Trouble lsp_references toggle<cr>", desc = "References" },
      { "<leader>li", "<cmd>Trouble lsp_implementations toggle<cr>", desc = "Implementations" },
      { "gd", "<cmd>Trouble lsp_definitions toggle<cr>", desc = "Definitions" },
      { "gY", "<cmd>Trouble lsp_type_definitions toggle<cr>", desc = "Type definitions" },
      { "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix" },
      { "<leader>tl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list" },
    },
    opts = {},
  },
  {
    "echasnovski/mini.align",
    version = "*",
    keys = { "ga", "gA" },
    config = function() require("mini.align").setup() end,
  },
  {
    "gbprod/substitute.nvim",
    config = function() require "user.plugins.config.substitute" end,
  },
  {
    "gbprod/yanky.nvim",
    config = function() require "user.plugins.config.yanky" end,
  },
  {
    "chentoast/marks.nvim",
    config = true,
  },
  {
    "echasnovski/mini.trailspace",
    version = "*",
    config = function() require "user.plugins.config.mini-trailspace" end,
    cmd = { "StripWhitespace", "StripLastLines" },
  },
  {
    "folke/todo-comments.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require "user.plugins.config.todo-comments" end,
    cmd = { "TodoQuickFix", "TodoLocList" },
    keys = { "<leader>toq", "<leader>tol" },
  },
  {
    "willothy/flatten.nvim",
    config = true,
  },
  {
    "kevinhwang91/nvim-ufo",
    dependencies = "kevinhwang91/promise-async",
    event = "BufReadPost",
    opts = {
      provider_selector = function()
        return { "treesitter", "indent" }
      end,
    },
    keys = {
      { "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
      { "zp", function() require("ufo").peekFoldedLinesUnderCursor() end, desc = "Peek fold" },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = "markdown",
    opts = {},
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    keys = {
      { "<leader>fR", function() require("grug-far").open() end, desc = "Search and replace" },
      { "<leader>fR", function() require("grug-far").with_visual_selection() end, mode = "v", desc = "Search and replace (selection)" },
    },
    opts = {},
  },
}

local opts = {
  concurrency = 16,
}

require("lazy").setup(plugins, opts)
