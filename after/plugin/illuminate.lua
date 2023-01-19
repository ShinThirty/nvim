require("illuminate").configure {
  -- filetypes_denylist: filetypes to not illuminate, this overrides filetypes_allowlist
  filetypes_denylist = {
    "alpha",
    "dirvish",
    "fugitive",
    "help",
    "undotree",
    "oil",
  },
}
