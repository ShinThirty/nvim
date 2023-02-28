local luasnip = require "luasnip"
local cmp = require "cmp"

local has_words_before = function()
  if vim.api.nvim_buf_get_option(0, "buftype") == "prompt" then return false end
  local line, col = unpack(vim.api.nvim_win_get_cursor(0))
  return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match "%s" == nil
end

local M = {}

M.feedkey = function(key, mode)
  mode = mode or "n"
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(key, true, true, true), mode, true)
end

M.mapping = {
  ["<Tab>"] = cmp.mapping(function(fallback)
    if cmp.visible() then
      cmp.select_next_item()
    elseif luasnip.expand_or_jumpable() then
      luasnip.expand_or_jump()
    elseif has_words_before() then
      cmp.complete()
    else
      fallback()
    end
  end, { "i", "s" }),
  ["<S-Tab>"] = cmp.mapping(function(fallback)
    if cmp.visible() then
      cmp.select_prev_item()
    elseif luasnip.jumpable(-1) then
      luasnip.jump(-1)
    else
      fallback()
    end
  end, { "i", "s" }),
  ["<Down>"] = cmp.mapping(cmp.mapping.select_next_item { behavior = cmp.SelectBehavior.Select }, { "i" }),
  ["<Up>"] = cmp.mapping(cmp.mapping.select_prev_item { behavior = cmp.SelectBehavior.Select }, { "i" }),
  ["<C-b>"] = cmp.mapping(cmp.mapping.scroll_docs(-4), { "i" }),
  ["<C-f>"] = cmp.mapping(cmp.mapping.scroll_docs(4), { "i" }),
  ["<C-Space>"] = cmp.mapping(cmp.mapping.complete {}, { "i" }),
  ["<C-e>"] = cmp.mapping { i = cmp.mapping.close() },
  ["<CR>"] = cmp.mapping {
    i = function(fallback)
      if cmp.visible() then
        cmp.confirm { behavior = cmp.ConfirmBehavior.Replace, select = false }
      elseif vim.api.nvim_call_function("delimitMate#WithinEmptyPair", {}) then
        M.feedkey "<Plug>delimitMateCR"
      else
        fallback()
      end
    end,
  },
}

return M
