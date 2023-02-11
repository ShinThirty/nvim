vim.o.completeopt = "menu,menuone,noselect"

local t = function(str) return vim.api.nvim_replace_termcodes(str, true, true, true) end

-- Setup autopairs before nvim-cmp so that the <CR> mapping is populated correctly
local npairs = require "nvim-autopairs"
npairs.setup()

local cmp = require "cmp"
local lspkind = require "lspkind"
cmp.setup {
  enabled = function()
    return vim.api.nvim_buf_get_option(0, "buftype") ~= "prompt" or require("cmp_dap").is_dap_buffer()
  end,
  snippet = {
    -- REQUIRED - you must specify a snippet engine
    expand = function(args)
      vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
    end,
  },
  mapping = {
    ["<Tab>"] = cmp.mapping {
      c = function()
        if cmp.visible() then
          cmp.select_next_item { behavior = cmp.SelectBehavior.Insert }
        else
          cmp.complete()
        end
      end,
      i = function(fallback)
        if cmp.visible() then
          cmp.select_next_item { behavior = cmp.SelectBehavior.Insert }
        elseif vim.fn["UltiSnips#CanJumpForwards"]() == 1 then
          vim.api.nvim_feedkeys(t "<Plug>(ultisnips_jump_forward)", "m", true)
        else
          fallback()
        end
      end,
      s = function(fallback)
        if vim.fn["UltiSnips#CanJumpForwards"]() == 1 then
          vim.api.nvim_feedkeys(t "<Plug>(ultisnips_jump_forward)", "m", true)
        else
          fallback()
        end
      end,
    },
    ["<S-Tab>"] = cmp.mapping {
      c = function()
        if cmp.visible() then
          cmp.select_prev_item { behavior = cmp.SelectBehavior.Insert }
        else
          cmp.complete()
        end
      end,
      i = function(fallback)
        if cmp.visible() then
          cmp.select_prev_item { behavior = cmp.SelectBehavior.Insert }
        elseif vim.fn["UltiSnips#CanJumpBackwards"]() == 1 then
          return vim.api.nvim_feedkeys(t "<Plug>(ultisnips_jump_backward)", "m", true)
        else
          fallback()
        end
      end,
      s = function(fallback)
        if vim.fn["UltiSnips#CanJumpBackwards"]() == 1 then
          return vim.api.nvim_feedkeys(t "<Plug>(ultisnips_jump_backward)", "m", true)
        else
          fallback()
        end
      end,
    },
    ["<Down>"] = cmp.mapping(cmp.mapping.select_next_item { behavior = cmp.SelectBehavior.Select }, { "i" }),
    ["<Up>"] = cmp.mapping(cmp.mapping.select_prev_item { behavior = cmp.SelectBehavior.Select }, { "i" }),
    ["<C-n>"] = cmp.mapping {
      c = function()
        if cmp.visible() then
          cmp.select_next_item { behavior = cmp.SelectBehavior.Select }
        else
          vim.api.nvim_feedkeys(t "<Down>", "n", true)
        end
      end,
      i = function(fallback)
        if cmp.visible() then
          cmp.select_next_item { behavior = cmp.SelectBehavior.Select }
        else
          fallback()
        end
      end,
    },
    ["<C-p>"] = cmp.mapping {
      c = function()
        if cmp.visible() then
          cmp.select_prev_item { behavior = cmp.SelectBehavior.Select }
        else
          vim.api.nvim_feedkeys(t "<Up>", "n", true)
        end
      end,
      i = function(fallback)
        if cmp.visible() then
          cmp.select_prev_item { behavior = cmp.SelectBehavior.Select }
        else
          fallback()
        end
      end,
    },
    ["<C-b>"] = cmp.mapping(cmp.mapping.scroll_docs(-4), { "i", "c" }),
    ["<C-f>"] = cmp.mapping(cmp.mapping.scroll_docs(4), { "i", "c" }),
    ["<C-Space>"] = cmp.mapping(cmp.mapping.complete(), { "i", "c" }),
    ["<C-e>"] = cmp.mapping { i = cmp.mapping.close(), c = cmp.mapping.close() },
    ["<CR>"] = cmp.mapping {
      i = function(fallback)
        if cmp.visible() then
          cmp.confirm { behavior = cmp.ConfirmBehavior.Replace, select = false }
        else
          fallback()
        end
      end,
      c = function(fallback)
        if cmp.visible() then
          cmp.confirm { behavior = cmp.ConfirmBehavior.Replace, select = false }
        else
          fallback()
        end
      end,
    },
  },
  sources = cmp.config.sources {
    { name = "nvim_lsp" },
    { name = "tags" },
    { name = "treesitter" },
    { name = "ultisnips" }, -- For ultisnips users.
    { name = "calc" },
    { name = "rg", keyword_length = 3 },
    { name = "buffer" },
  },
  formatting = {
    format = lspkind.cmp_format {
      mode = "symbol", -- show only symbol annotations
      maxwidth = 50, -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
      ellipsis_char = "...", -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
    },
  },
}

-- Set configuration for specific filetype.
cmp.setup.filetype("gitcommit", {
  sources = cmp.config.sources {
    { name = "buffer" },
  },
})
cmp.setup.filetype({ "dap-repl", "dapui_watches", "dapui_hover" }, {
  sources = cmp.config.sources {
    { name = "dap" },
  },
})
cmp.setup.filetype({ "text", "markdown" }, {
  sources = cmp.config.sources {
    { name = "nvim_lsp" },
    { name = "tags" },
    { name = "treesitter" },
    { name = "ultisnips" }, -- For ultisnips users.
    { name = "calc" },
    { name = "rg", keyword_length = 3 },
    { name = "buffer" },
    {
      name = "look",
      keyword_length = 2,
      option = {
        convert_case = true,
        loud = true,
      },
    },
  },
})

-- Use buffer source for `/`.
cmp.setup.cmdline("/", {
  completion = { autocomplete = false },
  sources = {
    { name = "buffer", option = { keyword_pattern = [=[[^[:blank:]].*]=] } },
  },
})

-- Use cmdline & path source for ':'.
cmp.setup.cmdline(":", {
  completion = { autocomplete = false },
  sources = cmp.config.sources {
    { name = "path" },
    { name = "cmdline" },
  },
})
