local wk = require "which-key"

-- Setup which-key with custom options
wk.setup {
  preset = "modern",
  delay = 300,
  icons = {
    breadcrumb = "»",
    separator = "➜",
    group = "+",
  },
  win = {
    border = "single",
    padding = { 1, 2 },
  },
}

-- Register all keybindings using the new v3 API
wk.add {
  -- ══════════════════════════════════════════════════════════
  -- LEADER KEY GROUPS
  -- ══════════════════════════════════════════════════════════

  -- Find operations
  { "<leader>f", group = " Find" },
  { "<leader>ff", desc = "Find files" },
  { "<leader>fr", desc = "Recent files (frecency)" },
  { "<leader>fg", desc = "Grep search" },
  { "<leader>fb", desc = "Buffers" },
  { "<leader>fh", desc = "Help tags" },
  { "<leader>fm", desc = "Marks" },
  { "<leader>fk", desc = "Keymaps" },
  { "<leader>fn", desc = "Notifications" },
  { "<leader>fR", desc = "Search and replace" },

  -- Git operations (gitsigns)
  { "<leader>g", group = " Git" },
  { "<leader>gb", desc = "Blame line" },
  { "<leader>GB", desc = "Blame buffer" },
  { "<leader>gd", desc = "Diff" },
  { "<leader>gD", desc = "Diff parent" },
  { "<leader>gs", desc = "Stage hunk" },
  { "<leader>gr", desc = "Reset hunk" },
  { "<leader>gS", desc = "Stage buffer" },
  { "<leader>gR", desc = "Reset buffer" },
  { "<leader>gu", desc = "Undo stage hunk" },
  { "<leader>gp", desc = "Preview hunk" },

  -- LSP operations
  { "<leader>l", group = " LSP" },
  { "<leader>la", desc = "Code action" },
  { "<leader>lr", desc = "References" },
  { "<leader>li", desc = "Implementation" },
  { "<leader>lR", desc = "Rename" },
  { "<leader>ls", desc = "Signature help" },
  { "<leader>ll", desc = "Code lens" },
  { "<leader>lw", desc = "Workspace symbol" },

  -- Diagnostics (trouble.nvim)
  { "<leader>d", group = " Diagnostics" },
  { "<leader>dd", desc = "Buffer diagnostics" },
  { "<leader>da", desc = "All diagnostics" },

  -- Toggle operations
  { "<leader>t", group = " Toggle" },
  { "<leader>tw", desc = "Line wrap" },
  { "<leader>tz", desc = "Folding" },
  { "<leader>tb", desc = "Git blame" },
  { "<leader>td", desc = "Git deleted lines" },
  { "<leader>tq", desc = "Quickfix" },
  { "<leader>tl", desc = "Location list" },
  { "<leader>ta", desc = "Toggle alternate" },
  { "<leader>tD", desc = "Diagnostics" },
  { "<leader>tn", desc = "Relative line numbers" },
  { "<leader>th", desc = "Search highlighting" },
  { "<leader>ti", desc = "Inlay hints" },

  -- Move/Swap operations
  { "<leader>m", group = " Move/Swap" },
  { "<leader>ma", desc = "Swap next argument" },
  { "<leader>mf", desc = "Swap next function" },
  { "<leader>mc", desc = "Swap next class" },
  { "<leader>MA", desc = "Swap previous argument" },
  { "<leader>MF", desc = "Swap previous function" },
  { "<leader>MC", desc = "Swap previous class" },

  -- Peek definitions (treesitter)
  { "<leader>p", group = " Peek" },
  { "<leader>pfun", desc = "Peek function" },
  { "<leader>pcls", desc = "Peek class" },

  -- Join/Split operations (treesj)
  { "<leader>j", desc = "Toggle join/split" },
  { "<leader>jj", desc = "Join block" },
  { "<leader>js", desc = "Split block" },

  -- Todo comments
  { "<leader>to", group = "+todo" },
  { "<leader>toq", desc = "Todo quickfix" },
  { "<leader>tol", desc = "Todo location list" },

  -- Git (uppercase G, diffview + snacks)
  { "<leader>G", group = " Git" },
  { "<leader>GD", group = "+diffview" },
  { "<leader>GDo", desc = "Diffview open" },
  { "<leader>GDf", desc = "Diffview file history (file)" },
  { "<leader>GDh", desc = "Diffview file history (branch)" },
  { "<leader>GDq", desc = "Diffview close" },
  { "<leader>GS", desc = "Git files (snacks)" },
  { "<leader>Gl", group = "+log" },
  { "<leader>Glo", desc = "Git log" },
  { "<leader>Glb", desc = "Git log (file)" },
  { "<leader>Go", desc = "Open in git host" },

  -- Code operations
  { "<leader>c", group = " Code" },
  { "<leader>cR", desc = "Rename file (LSP)" },

  -- Session management
  { "<leader>S", group = " Session" },
  { "<leader>Ss", desc = "Save session" },
  { "<leader>Sl", desc = "Load session" },
  { "<leader>SL", desc = "Load last session" },

  -- Open operations
  { "<leader>o", group = " Open" },
  { "<leader>ou", desc = "Open URL at cursor" },
  { "<leader>or", desc = "Open plugin repo" },

  -- Substitute/Exchange
  { "<leader>s", desc = "Substitute range (operator)", mode = "n" },
  { "<leader>s", desc = "Substitute range (visual)", mode = "x" },
  { "<leader>ss", desc = "Substitute word" },

  -- Other leader mappings
  { "<leader>w", desc = "Delete buffer" },
  { "<leader>[", desc = "Toggle undotree" },
  { "<leader>]", desc = "Toggle symbols outline" },
  { "<leader>x", desc = "Toggle terminal" },
  { "<leader>z", desc = "Focus fold" },
  { "<leader>Q", desc = "Quit all" },
  { "<leader>?", desc = "Jump to last search position" },
  { "<leader><leader>z", desc = "Zen mode" },
  { "<leader>/w", desc = "Grep word" },

  -- ══════════════════════════════════════════════════════════
  -- NON-LEADER KEYBINDINGS
  -- ══════════════════════════════════════════════════════════

  -- Goto operations (g prefix)
  { "g", group = "+goto" },
  { "gd", desc = "Go to definition" },
  { "gY", desc = "Go to type definition" },
  { "g/", desc = "Instant ripgrep search" },
  { "g?", desc = "Print search matches count" },

  -- Previous operations ([ prefix)
  { "[", group = "+prev" },
  { "[d", desc = "Prev diagnostic" },
  { "[E", desc = "Prev error" },
  { "[c", desc = "Prev git hunk" },
  { "[m", desc = "Prev function start" },
  { "[M", desc = "Prev function end" },
  { "[[", desc = "Prev class start" },

  -- Next operations (] prefix)
  { "]", group = "+next" },
  { "]d", desc = "Next diagnostic" },
  { "]E", desc = "Next error" },
  { "]c", desc = "Next git hunk" },
  { "]m", desc = "Next function start" },
  { "]M", desc = "Next function end" },
  { "]]", desc = "Next class start" },

  -- ══════════════════════════════════════════════════════════
  -- TEXT OBJECTS (operator-pending and visual modes)
  -- ══════════════════════════════════════════════════════════

  -- Around text objects
  { "af", desc = "around function", mode = { "o", "x" } },
  { "ac", desc = "around class", mode = { "o", "x" } },
  { "ab", desc = "around block", mode = { "o", "x" } },
  { "al", desc = "around loop", mode = { "o", "x" } },
  { "ao", desc = "around conditional", mode = { "o", "x" } },
  { "aA", desc = "around argument", mode = { "o", "x" } },
  { "aK", desc = "around call", mode = { "o", "x" } },
  { "aO", desc = "around comment", mode = { "o", "x" } },
  { "at", desc = "around attribute", mode = { "o", "x" } },

  -- Inner text objects
  { "if", desc = "inner function", mode = { "o", "x" } },
  { "ic", desc = "inner class", mode = { "o", "x" } },
  { "ib", desc = "inner block", mode = { "o", "x" } },
  { "il", desc = "inner loop", mode = { "o", "x" } },
  { "io", desc = "inner conditional", mode = { "o", "x" } },
  { "iA", desc = "inner argument", mode = { "o", "x" } },
  { "iK", desc = "inner call", mode = { "o", "x" } },
  { "it", desc = "inner attribute", mode = { "o", "x" } },
  { "ih", desc = "inner git hunk", mode = { "o", "x" } },

  -- mini.ai text objects
  { "ae", desc = "around entire buffer", mode = { "o", "x" } },
  { "ie", desc = "inner entire buffer", mode = { "o", "x" } },
  { "aa", desc = "around argument", mode = { "o", "x" } },
  { "ia", desc = "inner argument", mode = { "o", "x" } },

  -- ══════════════════════════════════════════════════════════
  -- MISC OPERATIONS
  -- ══════════════════════════════════════════════════════════

  -- Substitute (replace text with register)
  { "s", desc = "Substitute (operator)", mode = "n" },
  { "ss", desc = "Substitute line", mode = "n" },
  { "S", desc = "Substitute to end of line", mode = "n" },
  { "s", desc = "Substitute (visual)", mode = "x" },

  -- Surround (mini.surround, nvim-surround-style keymaps)
  { "gz", group = "Surround" },
  { "gza", desc = "Add surround", mode = { "n", "x" } },
  { "gzd", desc = "Delete surround", mode = "n" },
  { "gzf", desc = "Find surround (right)", mode = "n" },
  { "gzF", desc = "Find surround (left)", mode = "n" },
  { "gzh", desc = "Highlight surround", mode = "n" },
  { "gzr", desc = "Replace surround", mode = "n" },

  -- Folding (nvim-ufo)
  { "zR", desc = "Open all folds" },
  { "zM", desc = "Close all folds" },
  { "zp", desc = "Peek fold" },
  { "zJ", desc = "Next opened fold" },
  { "zK", desc = "Prev opened fold" },

  -- Exchange
  { "cx", desc = "Exchange (operator)" },
  { "cxx", desc = "Exchange line" },
  { "cxc", desc = "Exchange cancel" },
  { "X", desc = "Exchange (visual)", mode = "x" },

  { "K", desc = "Hover documentation" },
  { "Y", desc = "Yank to end of line" },
  { "M", desc = "Split line at cursor" },
  { "-", desc = "Open parent directory (oil)" },
}

-- Windows-specific keymaps
if IS_WINDOWS then wk.add {
  { "<leader><leader>e", desc = "Open Explorer" },
} end
