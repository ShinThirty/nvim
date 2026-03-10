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

require("blink.cmp").setup {
  keymap = {
    ["<Tab>"] = { "select_next", "snippet_forward", "show", "fallback" },
    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
    ["<Down>"] = { "select_next", "fallback" },
    ["<Up>"] = { "select_prev", "fallback" },
    ["<CR>"] = { "accept", "fallback" },
    ["<C-b>"] = { "scroll_documentation_up", "fallback" },
    ["<C-f>"] = { "scroll_documentation_down", "fallback" },
    ["<C-Space>"] = { "show", "fallback" },
    ["<C-e>"] = { "cancel", "fallback" },
  },
  cmdline = {
    keymap = {
      ["<Tab>"] = { "accept", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
    },
    sources = function()
      local type = vim.fn.getcmdtype()
      if type == "/" or type == "?" then return { "buffer" } end
      if type == ":" then return { "cmdline", "path" } end
      return {}
    end,
  },
  sources = {
    default = { "lsp", "snippets", "buffer", "path" },
  },
  snippets = { preset = "luasnip" },
  completion = {
    list = { selection = { preselect = false, auto_insert = true } },
    ghost_text = { enabled = true },
    documentation = { auto_show = true },
    menu = {
      draw = {
        columns = { { "kind_icon" }, { "label", gap = 1 }, { "source_name" } },
      },
    },
  },
  appearance = {
    kind_icons = icons,
  },
}
