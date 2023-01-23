local ts = require "nvim-treesitter.configs"
ts.setup {
  -- A list of parser names, or "all"
  ensure_installed = { "bash", "haskell", "go", "gomod", "gowork", "lua", "python", "scala", "vim" },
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
  context_commentstring = {
    enable = true,
    enable_autocmd = false,
  },
  textobjects = {
    select = {
      enable = true,

      -- Automatically jump forward to textobj, similar to targets.vim
      lookahead = true,

      keymaps = {
        -- You can use the capture groups defined in textobjects.scm
        ["aratt"] = { query = "@attribute.outer", desc = "Select outer part of a attribute region" },
        ["iratt"] = { query = "@attribute.inner", desc = "Select inner part of a attribute region" },
        ["arblk"] = { query = "@block.outer", desc = "Select outer part of a block region" },
        ["irblk"] = { query = "@block.inner", desc = "Select inner part of a block region" },
        ["arcll"] = { query = "@call.outer", desc = "Select outer part of a call region" },
        ["ircll"] = { query = "@call.inner", desc = "Select inner part of a call region" },
        ["arcls"] = { query = "@class.outer", desc = "Select outer part of a class region" },
        ["ircls"] = { query = "@class.inner", desc = "Select inner part of a class region" },
        ["arcom"] = { query = "@comment.outer", desc = "Select outer part of a comment region" },
        ["arcon"] = { query = "@conditional.outer", desc = "Select outer part of a conditional region" },
        ["ircon"] = { query = "@conditional.inner", desc = "Select inner part of a conditional region" },
        ["arfrm"] = { query = "@frame.outer", desc = "Select outer part of a frame region" },
        ["irfrm"] = { query = "@frame.inner", desc = "Select inner part of a frame region" },
        ["arfun"] = { query = "@function.outer", desc = "Select outer part of a function region" },
        ["irfun"] = { query = "@function.inner", desc = "Select inner part of a function region" },
        ["arlop"] = { query = "@loop.outer", desc = "Select outer part of a loop region" },
        ["irlop"] = { query = "@loop.inner", desc = "Select inner part of a loop region" },
        ["arpar"] = { query = "@parameter.outer", desc = "Select outer part of a parameter region" },
        ["irpar"] = { query = "@parameter.inner", desc = "Select inner part of a parameter region" },
        ["irscp"] = { query = "@scopename.inner", desc = "Select inner part of a scopename region" },
        ["arstm"] = { query = "@statement.outer", desc = "Select outer part of a statement region" },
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
        ["<leader><leader>sp"] = "@parameter.outer",
        ["<leader><leader>sf"] = "@function.outer",
        ["<leader><leader>sc"] = "@class.outer",
      },
      swap_previous = {
        ["<leader><leader>sP"] = "@parameter.outer",
        ["<leader><leader>sF"] = "@function.outer",
        ["<leader><leader>sC"] = "@class.outer",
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
  matchup = {
    enable = true,
  },
  endwise = {
    enable = true,
  },
}

local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
parser_config.gotmpl = {
  install_info = {
    url = "https://github.com/ngalaiko/tree-sitter-go-template",
    files = { "src/parser.c" },
  },
  filetype = "gotmpl",
  used_by = { "gohtmltmpl", "gotexttmpl", "gotmpl" },
}

require("treesitter-context").setup()
