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
      "JoosepAlviste/nvim-ts-context-commentstring",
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
    event = "VeryLazy",
  },
  {
    "nvim-tree/nvim-web-devicons",
    config = function() require "user.plugins.config.devicons" end,
  },
  {
    "NvChad/nvim-colorizer.lua",
    config = function() require("colorizer").setup {} end,
  },
  {
    "kevinhwang91/nvim-hlslens",
    dependencies = "haya14busa/vim-asterisk",
    keys = { "n", "N", "*", "#", "g*", "g#" },
    config = function() require "user.plugins.config.hlslens" end,
  },
  {
    "RRethy/vim-illuminate",
    config = function() require("user.plugins.config.others").illuminate() end,
  },
  {
    "kosayoda/nvim-lightbulb",
    config = function() require("nvim-lightbulb").setup { autocmd = { enabled = true } } end,
  },
  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
  },
  {
    "rcarriga/nvim-notify",
    lazy = false,
    priority = 1000,
    config = function() require "user.plugins.config.notify" end,
  },
  {
    "mbbill/undotree",
    config = function() require("user.plugins.config.others").undotree() end,
    cmd = "UndotreeToggle",
  },
  "inkarkat/vim-CursorLineCurrentWindow",
  "sheerun/vim-polyglot",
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
        "aznhe21/actions-preview.nvim",
      },
      {
        "b0o/schemastore.nvim",
        event = "VeryLazy",
      },
    },
  },
  "folke/neodev.nvim",
  {
    "nvimtools/none-ls.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require "user.plugins.config.null_ls" end,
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
    "simrat39/symbols-outline.nvim",
    keys = "<leader>]",
    cmd = "SymbolsOutline",
    config = function() require("user.plugins.config.others").symbols_outline() end,
  },
  {
    "Kasama/nvim-custom-diagnostic-highlight",
    config = true,
  },
  {
    "ray-x/go.nvim",
    dependencies = { -- optional packages
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function() require "user.plugins.config.go" end,
    ft = { "go", "gomod" },
  },
  {
    "mrcjkb/haskell-tools.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope.nvim",
    },
    branch = "2.x.x",
    config = function() require "user.plugins.config.haskell-tools" end,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  },
  {
    "mrcjkb/haskell-snippets.nvim",
    config = function() require("user.plugins.config.others").haskell_snippets() end,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  },
  {
    "scalameta/nvim-metals",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require "user.plugins.config.metals" end,
    ft = { "scala", "sbt", "java" },
  },
  {
    "someone-stole-my-name/yaml-companion.nvim",
    dependencies = {
      { "neovim/nvim-lspconfig" },
      { "nvim-lua/plenary.nvim" },
      { "nvim-telescope/telescope.nvim" },
    },
    config = function() require "user.plugins.config.yaml_companion" end,
    ft = { "yaml" },
  },
  {
    "chrisbra/csv.vim",
    ft = { "csv" },
  },
  {
    "gennaro-tedesco/nvim-jqx",
    ft = { "json", "yaml" },
  },
  {
    "j-hui/fidget.nvim",
    opts = {},
  },
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    opts = {},
  },

  -- --------------------------------- DAP -------------------------------- --
  {
    "mfussenegger/nvim-dap",
    config = function() require "user.plugins.config.dap" end,
    dependencies = "ofirgall/goto-breakpoints.nvim",
  },
  {
    "theHamsta/nvim-dap-virtual-text",
    config = true,
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-treesitter/nvim-treesitter",
    },
  },

  -- ----------------------------- Completion ----------------------------- --
  {
    "L3MON4D3/LuaSnip",
    config = function() require("user.plugins.config.others").luasnip() end,
    event = "VeryLazy",
    build = "make install_jsregexp",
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
      "rcarriga/cmp-dap",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function() require "user.plugins.config.cmp" end,
    event = "InsertEnter",
  },
  {
    "Raimondi/delimitMate",
    event = "VeryLazy",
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
    "skywind3000/asyncrun.vim",
    cmd = {
      "Asyncbuild",
      "AsyncStop",
    },
  },
  {
    "numToStr/Comment.nvim",
    config = function() require("user.plugins.config.others").comment() end,
    keys = {
      { mode = "n", "gb" },
      { mode = "v", "gb" },
      { mode = "n", "gc" },
      { mode = "v", "gc" },
    },
  },
  {
    "goolord/alpha-nvim",
    config = function() require "user.plugins.config.alpha" end,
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
    "Shatur/neovim-session-manager",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require("user.plugins.config.others").session() end,
    cmd = "SessionManager",
    keys = {
      { mode = "n", "<leader>ss" },
      { mode = "n", "<leader>ls" },
    },
  },
  {
    "kylechui/nvim-surround",
    opts = {
      highlight = { duration = 500 },
      move_cursor = false,
    },
  },
  {
    "folke/which-key.nvim",
    config = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
      require("which-key").setup {}
    end,
  },
  { "Julian/vim-textobj-variable-segment", dependencies = "kana/vim-textobj-user" },
  { "adolenc/vim-textobj-toplevel", dependencies = "kana/vim-textobj-user" },
  { "deathlyfrantic/vim-textobj-blanklines", dependencies = "kana/vim-textobj-user" },
  { "idbrii/textobj-word-column.vim", dependencies = "kana/vim-textobj-user" },
  { "jceb/vim-textobj-uri", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-datetime", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-diff", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-entire", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-indent", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-lastpat", dependencies = "kana/vim-textobj-user" },
  { "kana/vim-textobj-line", dependencies = "kana/vim-textobj-user" },
  {
    "preservim/vim-textobj-quote",
    dependencies = "kana/vim-textobj-user",
    config = require("user.plugins.config.textobj_user").quote(),
  },
  {
    "preservim/vim-textobj-sentence",
    dependencies = "kana/vim-textobj-user",
    config = require("user.plugins.config.textobj_user").sentence(),
  },
  { "rsrchboy/vim-textobj-heredocs", dependencies = "kana/vim-textobj-user" },
  {
    "saaguero/vim-textobj-pastedtext",
    dependencies = "kana/vim-textobj-user",
    config = require("user.plugins.config.textobj_user").pastedtext(),
  },
  { "saihoooooooo/vim-textobj-space", dependencies = "kana/vim-textobj-user" },
  {
    "sgur/vim-textobj-parameter",
    dependencies = "kana/vim-textobj-user",
    config = require("user.plugins.config.textobj_user").parameter(),
  },
  { "somini/vim-textobj-fold", dependencies = "kana/vim-textobj-user" },
  { "thinca/vim-textobj-between", dependencies = "kana/vim-textobj-user" },
  { "whatyouhide/vim-textobj-xmlattr", dependencies = "kana/vim-textobj-user" },
  {
    "akinsho/toggleterm.nvim",
    keys = { "<leader>x" },
    config = function() require "user.plugins.config.toggleterm" end,
    version = "*",
  },

  -- ------------------------------ Telescope ----------------------------- --
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "cljoly/telescope-repo.nvim",
      "nvim-telescope/telescope-dap.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
      "nvim-telescope/telescope-live-grep-args.nvim",
    },
    config = function() require "user.plugins.config.telescope" end,
    cmd = "Telescope",
    keys = { "<leader>tr", "<leader>tf", "<F5>" },
  },
  {
    "luc-tielen/telescope_hoogle",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    config = function() require("user.plugins.config.others").telescope_hoogle() end,
    ft = { "haskell", "lhaskell", "cabal", "cabalproject" },
  },

  -- ------------------------- Buffer, Statusline ------------------------- --
  {
    "noib3/nvim-cokeline",
    config = function() require "user.plugins.config.cokeline" end,
  },
  {
    "freddiehaddad/feline.nvim",
    config = function() require "user.plugins.config.feline" end,
    dependencies = {
      {
        "lewis6991/gitsigns.nvim",
        config = function() require "user.plugins.config.gitsigns" end,
        lazy = true,
      },
    },
  },
  "SmiteshP/nvim-navic",

  -- --------------------------------- QOL -------------------------------- --
  "tpope/vim-abolish",
  "tpope/vim-capslock",
  "tpope/vim-characterize",
  "tpope/vim-eunuch",
  "tpope/vim-fugitive",
  "tpope/vim-speeddating",
  "tpope/vim-unimpaired",
  { "andymass/vim-matchup", config = function() require "user.plugins.config.matchup" end },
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
    "christoomey/vim-titlecase",
    keys = "gz",
  },
  {
    "junegunn/vim-easy-align",
    cmd = "EasyAlign",
  },
  {
    "antoinemadec/FixCursorHold.nvim",
    config = function() vim.g.curshold_updatime = 500 end,
  },
  {
    "Konfekt/FastFold",
    config = function() require("user.plugins.config.others").fastfold() end,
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
    "hinell/move.nvim",
    config = function() require "user.plugins.config.move" end,
  },
  {
    "folke/todo-comments.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    config = function() require "user.plugins.config.todo-comments" end,
    cmd = { "TodoQuickFix", "TodoLocList" },
  },
  {
    "folke/zen-mode.nvim",
    dependencies = "folke/twilight.nvim",
    config = function() require("user.plugins.config.others").zen_mode() end,
    cmd = "ZenMode",
    keys = "<leader><leader>z",
  },
  { "airblade/vim-rooter", config = function() require("user.plugins.config.others").vimrooter() end },
  {
    "willothy/flatten.nvim",
    config = true,
  },
}

local opts = {
  concurrency = 16,
}

require("lazy").setup(plugins, opts)
