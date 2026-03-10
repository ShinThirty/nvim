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
    "nvim-tree/nvim-web-devicons",
    config = function() require "user.plugins.config.devicons" end,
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
        "dnlhc/glance.nvim",
        config = function() require("glance").setup() end,
        cmd = "Glance",
      },
      {
        "b0o/schemastore.nvim",
        event = "VeryLazy",
        cond = not IS_WINDOWS,
      },
    },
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
    "ray-x/lsp_signature.nvim",
    dependencies = "nvim-lspconfig",
    config = function() require("user.plugins.config.others").lsp_signature() end,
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
    "stevearc/aerial.nvim",
    cmd = "AerialToggle",
    keys = "<leader>]",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("aerial").setup {
        backends = { "lsp", "treesitter", "markdown", "man" },
        layout = {
          default_direction = "prefer_right",
          placement = "edge",
        },
        attach_mode = "global",
        filter_kind = false,
        show_guides = true,
      }
      vim.keymap.set("n", "<leader>]", "<cmd>AerialToggle<CR>", { silent = true })
    end,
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
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    branch = "2.x.x",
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
    "scalameta/nvim-metals",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require "user.plugins.config.metals" end,
    ft = { "scala", "sbt", "java" },
    cond = not IS_WINDOWS,
  },
  {
    "j-hui/fidget.nvim",
    opts = {},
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
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-calc",
      "hrsh7th/cmp-cmdline",
      "hrsh7th/cmp-emoji",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-path",
      "lukas-reineke/cmp-rg",
      "octaltree/cmp-look",
      "quangnguyen30192/cmp-nvim-tags",
      "ray-x/cmp-treesitter",
      { "rcarriga/cmp-dap", cond = not IS_WINDOWS },
      "saadparwaiz1/cmp_luasnip",
    },
    config = function() require "user.plugins.config.cmp" end,
    event = "InsertEnter",
  },
  {
    "echasnovski/mini.pairs",
    version = "*",
    event = "InsertEnter",
    config = function() require("mini.pairs").setup() end,
  },
  {
    "echasnovski/mini.comment",
    version = "*",
    keys = { "gc", "gb", { "<C-/>", mode = { "n", "v", "i" } } },
    config = function()
      require("mini.comment").setup()
      -- Add Ctrl-/ mappings for commenting
      vim.keymap.set("n", "<C-/>", "gcc", { remap = true, silent = true })
      vim.keymap.set("i", "<C-/>", "<C-o>gcc", { remap = true, silent = true })
      vim.keymap.set("v", "<C-/>", "gc", { remap = true, silent = true })
    end,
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
    dependencies = { "nvim-tree/nvim-web-devicons" },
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
  "tpope/vim-unimpaired",
  {
    "rhysd/clever-f.vim",
    config = function() require("user.plugins.config.others").clever_f() end,
    event = "VeryLazy",
  },
  {
    "romainl/vim-qf",
    config = function() require "user.plugins.config.qfloc" end,
    event = "VeryLazy",
  },
  {
    "kevinhwang91/nvim-bqf",
    config = function() require "user.plugins.config.bqf" end,
    event = "VeryLazy",
  },
  {
    "echasnovski/mini.align",
    version = "*",
    keys = { "ga", "gA" },
    config = function() require("mini.align").setup() end,
  },
  {
    "anuvyklack/pretty-fold.nvim",
    config = function() require "user.plugins.config.pretty_fold" end,
  },
  {
    "rmagatti/alternate-toggler",
    config = function() vim.keymap.set("n", "<leader>ta", "<Cmd>:ToggleAlternate<CR>") end,
    cmd = "ToggleAlternate",
    keys = "<leader>ta",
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
}

local opts = {
  concurrency = 16,
}

require("lazy").setup(plugins, opts)
