local lazypath = require("user.globals").lazy_path .. "/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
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
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    config = function() require "user.plugins.config.colorscheme" end,
  },

  -- -------------------------------- Looks ------------------------------- --
  {
    "romus204/tree-sitter-manager.nvim",
    lazy = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter-context",
      {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
      },
      {
        "windwp/nvim-ts-autotag",
        opts = {},
      },
    },
    config = function() require "user.plugins.config.treesitter" end,
  },
  {
    "Wansmer/treesj",
    config = function() require "user.plugins.config.treesj" end,
    keys = { "<leader>j", "<leader>jj", "<leader>js" },
  },
  {
    "nvim-mini/mini.icons",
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
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    opts = {
      -- gruvbox's green and red over its hard background, dark enough to keep gray comments readable
      highlights = {
        line_insert = "#303322",
        line_delete = "#382523",
        char_insert = "#3c3f22",
        char_delete = "#572b26",
      },
    },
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
          -- vtsls is the TypeScript server; ts_ls stays off where an old install is left
          automatic_enable = { exclude = { "ts_ls" } },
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
      -- mason-lspconfig only installs the servers, so they're listed here to be updated
      vim.list_extend(tools, globals.servers)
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
    },
    init = function() require("user.plugins.config.others").refactoring() end,
  },
  {
    "mrcjkb/haskell-tools.nvim",
    version = "^11",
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
      "<leader><leader>dt",
      "<leader><leader>dT",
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
    },
    cond = not IS_WINDOWS,
  },
  {
    "leoluz/nvim-dap-go",
    config = true,
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    ft = "go",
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
    "nvim-mini/mini.pairs",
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
      {
        "<leader>Ss",
        function()
          -- Under the session's project, as on quit (autocmds.lua), then back
          local cwd = vim.fn.getcwd()
          require("persistence").fire "SavePre"
          require("persistence").save()
          vim.cmd.cd(cwd)
        end,
        desc = "Save session",
      },
      { "<leader>Sl", function() require("persistence").load() end, desc = "Load session" },
      { "<leader>SL", function() require("persistence").load { last = true } end, desc = "Load last session" },
    },
  },
  {
    "nvim-mini/mini.surround",
    version = "*",
    keys = { "gz" },
    config = function()
      require("mini.surround").setup {
        highlight_duration = 500,
        mappings = {
          add = "gza",
          delete = "gzd",
          find = "gzf",
          find_left = "gzF",
          highlight = "gzh",
          replace = "gzr",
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
    "nvim-mini/mini.ai",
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
    dependencies = { "nvim-mini/mini.icons" },
  },
  "SmiteshP/nvim-navic",

  -- --------------------------------- QOL -------------------------------- --
  "tpope/vim-abolish",
  "tpope/vim-eunuch",
  {
    "nvim-mini/mini.bracketed",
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
    "nvim-mini/mini.align",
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
    "nvim-mini/mini.trailspace",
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
      provider_selector = function() return { "treesitter", "indent" } end,
    },
    keys = {
      { "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
      { "zp", function() require("ufo").peekFoldedLinesUnderCursor() end, desc = "Peek fold" },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    opts = {},
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    keys = {
      { "<leader>fR", function() require("grug-far").open() end, desc = "Search and replace" },
      {
        "<leader>fR",
        function() require("grug-far").with_visual_selection() end,
        mode = "v",
        desc = "Search and replace (selection)",
      },
    },
    opts = {},
  },
}

local opts = {
  concurrency = 16,
}

require("lazy").setup(plugins, opts)

-- Built-in optional plugins (Neovim 0.12+)
vim.cmd.packadd "nvim.undotree"
vim.cmd.packadd "nohlsearch"
vim.cmd.packadd "cfilter"
