local alpha = {
  sections = {
    lualine_a = { function() return [[Alpha]] end },
  },
  filetypes = { "alpha" },
}

local dirvish = {
  sections = {
    lualine_a = { function() return [[Dirvish]] end },
  },
  filetypes = { "dirvish" },
}

local tagbar = {
  sections = {
    lualine_a = { function() return [[Tagbar]] end },
  },
  filetypes = { "tagbar" },
}

local undotree = {
  sections = {
    lualine_a = { function() return [[Undotree]] end },
  },
  filetypes = { "undotree" },
}

local undotree_diff = {
  sections = {
    lualine_a = { function() return [[Diff]] end },
  },
  filetypes = { "diff" },
}

require("lualine").setup {
  options = {
    icons_enabled = true,
    theme = "auto",
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    globalstatus = false,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { "filename" },
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {
    lualine_a = { "buffers" },
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = { "tabs" },
  },
  winbar = {},
  inactive_winbar = {},
  extensions = { "fugitive", "man", alpha, dirvish, tagbar, undotree, undotree_diff },
}
