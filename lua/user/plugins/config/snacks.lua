require("snacks").setup {
  bigfile = {},
  quickfile = {},
  picker = {
    win = {
      input = {
        keys = {
          ["<Esc>"] = { "close", mode = { "i", "n" } },
          ["<C-j>"] = { "list_down", mode = { "i", "n" } },
          ["<C-k>"] = { "list_up", mode = { "i", "n" } },
        },
      },
    },
  },
  notifier = {
    style = "minimal",
  },
  rename = {},
  gitbrowse = {},
  indent = {},
  scope = {},
  toggle = {},
  bufdelete = {},
  scroll = {},
  dim = {},
  dashboard = {
    preset = {
      header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
      keys = {
        {
          icon = " ",
          key = "1",
          desc = "Load last session",
          action = ":lua require('persistence').load({ last = true })",
        },
        { icon = " ", key = "2", desc = "Load session", action = ":lua require('persistence').load()" },
        { icon = " ", key = "e", desc = "New file", action = ":ene | startinsert" },
        { icon = "󰙰 ", key = "o", desc = "Recent files", action = ":lua Snacks.picker.recent()" },
        { icon = "󰈞 ", key = "f", desc = "Find file", action = ":lua Snacks.picker.files()" },
        { icon = "󰅩 ", key = "p", desc = "Find project", action = ":lua Snacks.picker.projects()" },
        { icon = "󰊄 ", key = "r", desc = "Find word", action = ":lua Snacks.picker.grep()" },
        { icon = " ", key = "g", desc = "Find modified file", action = ":lua Snacks.picker.git_status()" },
        { icon = " ", key = "m", desc = "Show marks", action = ":lua Snacks.picker.marks()" },
        { icon = " ", key = "t", desc = "Show todo", action = ":TodoQuickFix" },
        { icon = " ", key = "l", desc = "Lazy", action = ":Lazy" },
        { icon = " ", key = "u", desc = "Sync plugins", action = ":Lazy sync" },
        { icon = "󰋠 ", key = "h", desc = "Check health", action = ":checkhealth" },
        { icon = "󰅚 ", key = "q", desc = "Quit", action = ":qa" },
      },
    },
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
      { section = "recent_files", cwd = true, limit = 9, padding = 1 },
      { section = "startup" },
    },
  },
  terminal = {},
  words = {},
  zen = {},
  input = {},
}

local map = vim.keymap.set
local opts = { silent = true }

-- Find operations
map("n", "<leader>ff", function() Snacks.picker.smart() end, opts)
map("n", "<leader>fr", function() Snacks.picker.recent() end, opts)
map("n", "<leader>fg", function() Snacks.picker.grep() end, opts)
map("n", "<leader>fb", function() Snacks.picker.buffers() end, opts)
map("n", "<leader>fh", function() Snacks.picker.help() end, opts)
map("n", "<leader>fm", function() Snacks.picker.marks() end, opts)
map("n", "<leader>fk", function() Snacks.picker.keymaps() end, opts)
map("n", "<leader>fn", function() Snacks.picker.notifications() end, opts)

-- Search operations (set mark G before searching so <leader>? can jump back)
map("n", "<leader>/w", function()
  vim.cmd "normal! mG"
  Snacks.picker.grep_word()
end, opts)
map("n", "g/", function()
  vim.cmd "normal! mG"
  Snacks.picker.grep()
end, opts)

-- Git operations
map("n", "<leader>GS", function() Snacks.picker.git_files() end, opts)
map("n", "<leader>Glo", function() Snacks.picker.git_log() end, opts)
map("n", "<leader>Glb", function() Snacks.picker.git_log_file() end, opts)

-- Terminal
map("n", "<leader>x", function() Snacks.terminal.toggle() end, opts)

-- Zen mode
map("n", "<leader><leader>z", function() Snacks.zen() end, opts)

-- Buffer delete
map("n", "<leader>w", function() Snacks.bufdelete() end, opts)

-- Git browse
map({ "n", "v" }, "<leader>Go", function() Snacks.gitbrowse() end, opts)

-- Rename file
map("n", "<leader>cR", function() Snacks.rename.rename_file() end, opts)

-- Toggles
map("n", "<leader>tw", function() Snacks.toggle.option("wrap"):toggle() end, opts)
map("n", "<leader>tD", function() Snacks.toggle.diagnostics():toggle() end, opts)
map("n", "<leader>tn", function() Snacks.toggle.option("relativenumber"):toggle() end, opts)
map("n", "<leader>ti", function() Snacks.toggle.inlay_hints():toggle() end, opts)
