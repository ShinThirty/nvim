local icons = {
  Text = "",
  Method = "󰆧",
  Function = "󰊕",
  Constructor = "⌘",
  Field = "󰜢",
  Variable = "󰈜",
  Class = "󰠱",
  Interface = "",
  Module = "󰏓",
  Property = "󰜢",
  Unit = "󰑭",
  Value = "󰎠",
  Enum = "",
  Keyword = "󰔌",
  Snippet = "󰅱",
  Color = "󰏘",
  File = "󰈙",
  Reference = "󰈇",
  Folder = "",
  EnumMember = "",
  Constant = "󰐀",
  Struct = "󰙅",
  Event = "",
  Operator = "󰆕",
  TypeParameter = "󰊄",
}

local cmp = require "cmp"
local cmp_autopairs = require "nvim-autopairs.completion.cmp"
local cmp_mappings = require "user.plugins.config.cmp.mappings"

cmp.setup {
  enabled = function()
    return vim.api.nvim_buf_get_option(0, "buftype") ~= "prompt" or require("cmp_dap").is_dap_buffer()
  end,
  snippet = {
    expand = function(args) require("luasnip").lsp_expand(args.body) end,
  },
  formatting = {
    fields = { "kind", "abbr", "menu" },
    format = function(entry, vim_item)
      vim_item.menu = vim_item.kind
        .. " "
        .. ({
          buffer = "[Buf]",
          calc = "[Calc]",
          emoji = "[Emoji]",
          look = "[Look]",
          luasnip = "[Snip]",
          nvim_lsp = "[Lsp]",
          omni = "[Omni]",
          path = "[Path]",
          rg = "[Rg]",
          tags = "[Tags]",
          treesitter = "[Tree]",
        })[entry.source.name]
      vim_item.kind = icons[vim_item.kind]
      return vim_item
    end,
  },
  mapping = cmp.mapping.preset.insert(cmp_mappings.mapping),
  sources = cmp.config.sources {
    { name = "nvim_lsp" },
    { name = "luasnip" },
    {
      name = "buffer",
      option = {
        get_bufnrs = function()
          local bufs = {}
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            bufs[vim.api.nvim_win_get_buf(win)] = true
          end
          return vim.tbl_keys(bufs)
        end,
      },
    },
    { name = "path" },
    { name = "calc" },
    { name = "tags" },
    { name = "treesitter" },
    { name = "rg", keyword_length = 3 },
  },
  window = {
    documentation = {
      winhighlight = "NormalFloat:CmpDocumentation,FloatBorder:CmpDocumentationBorder",
    },
  },
  experimental = {
    ghost_text = true,
  },
}

local cmdline_formatting = {
  format = function(_, vim_item)
    vim_item.kind = ""
    vim_item.menu = ""
    return vim_item
  end,
}

local cmdline_mapping = cmp.mapping.preset.insert {
  ["<C-j>"] = cmp.mapping {
    c = function()
      if cmp.visible() then
        cmp.select_next_item { behavior = cmp.SelectBehavior.Insert }
      else
        cmp_mappings.feedkey "<Down>"
      end
    end,
  },
  ["<C-k>"] = cmp.mapping {
    c = function()
      if cmp.visible() then
        cmp.select_prev_item { behavior = cmp.SelectBehavior.Insert }
      else
        cmp_mappings.feedkey "<Up>"
      end
    end,
  },
  ["<Tab>"] = cmp.mapping {
    c = function(fallback)
      if cmp.visible() then
        cmp.confirm { select = true }
      else
        fallback()
      end
    end,
  },
}

cmp.setup.cmdline("/", {
  formatting = cmdline_formatting,
  mapping = cmdline_mapping,
  sources = cmp.config.sources {
    { name = "buffer" },
  },
})

cmp.setup.cmdline(":", {
  formatting = cmdline_formatting,
  mapping = cmdline_mapping,
  sources = cmp.config.sources {
    { name = "cmdline" },
    { name = "buffer" },
    { name = "path" },
  },
})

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
    { name = "emoji" },
  },
})

cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
