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

  -- Git operations
  { "<leader>g", group = " Git" },
  { "<leader>gg", desc = "Status" },
  { "<leader>gb", desc = "Blame" },
  { "<leader>gd", desc = "Diff" },
  { "<leader>gD", desc = "Diff parent" },
  { "<leader>gl", desc = "Log" },
  { "<leader>gL", desc = "All commits" },
  { "<leader>gB", desc = "Buffer commits" },
  { "<leader>gf", desc = "Git files (modified)" },
  { "<leader>gh", desc = "History (file snapshots)" },
  { "<leader>ge", desc = "Edit working tree version" },
  { "<leader>gs", desc = "Stage hunk" },
  { "<leader>gr", desc = "Reset hunk" },
  { "<leader>gS", desc = "Stage buffer" },
  { "<leader>gR", desc = "Reset buffer" },
  { "<leader>gu", desc = "Undo stage hunk" },
  { "<leader>gU", desc = "Undo working tree changes" },
  { "<leader>gp", desc = "Preview hunk" },

  -- LSP operations
  { "<leader>l", group = " LSP" },
  { "<leader>la", desc = "Code action" },
  { "<leader>lr", desc = "References" },
  { "<leader>li", desc = "Implementation" },
  { "<leader>lR", desc = "Rename" },
  { "<leader>ls", desc = "Signature help" },
  { "<leader>lf", desc = "Format" },
  { "<leader>ll", desc = "Code lens" },

  -- Diagnostics
  { "<leader>d", group = " Diagnostics" },
  { "<leader>dd", desc = "Show diagnostic" },
  { "<leader>da", desc = "All diagnostics (quickfix)" },
  { "<leader>de", desc = "All errors (quickfix)" },
  { "<leader>dw", desc = "All warnings (quickfix)" },
  { "<leader>dl", desc = "Local diagnostics (loclist)" },
  { "<leader>dc", group = "+document" },
  { "<leader>dcs", desc = "Document symbols" },

  -- Debug (DAP)
  { "<leader>D", group = " Debug" },
  { "<leader>Dc", desc = "Continue" },
  { "<leader>Db", desc = "Toggle breakpoint" },
  { "<leader>DB", desc = "Conditional breakpoint" },
  { "<leader>Ds", desc = "Step over" },
  { "<leader>Di", desc = "Step into" },
  { "<leader>Do", desc = "Step out" },
  { "<leader>Dr", desc = "REPL toggle" },
  { "<leader>Dl", desc = "Run last" },
  { "<leader>Dk", desc = "Hover/eval" },

  -- Buffer operations
  { "<leader>b", group = " Buffer" },
  { "<leader>bd", desc = "Delete buffer" },
  { "<leader>bn", desc = "Next buffer" },
  { "<leader>bp", desc = "Previous buffer" },
  { "<leader>bl", desc = "List buffers" },

  -- Window operations
  { "<leader>w", group = " Window" },
  { "<leader>wv", desc = "Split vertical" },
  { "<leader>ws", desc = "Split horizontal" },
  { "<leader>wc", desc = "Close window" },
  { "<leader>wo", desc = "Only this window" },
  { "<leader>w=", desc = "Equal size" },

  -- Toggle operations
  { "<leader>t", group = " Toggle" },
  { "<leader>ts", desc = "Spell check" },
  { "<leader>tw", desc = "Line wrap" },
  { "<leader>tn", desc = "Line numbers" },
  { "<leader>tr", desc = "Relative numbers" },
  { "<leader>tp", desc = "Paste mode" },
  { "<leader>tz", desc = "Folding" },
  { "<leader>th", desc = "Highlight search" },
  { "<leader>tb", desc = "Git blame" },
  { "<leader>td", desc = "Git deleted lines" },
  { "<leader>tq", desc = "Quickfix" },
  { "<leader>tl", desc = "Location list" },
  { "<leader>tm", desc = "Matching paren highlight" },
  { "<leader>ta", desc = "Toggle alternate" },

  -- Quickfix/Location list
  { "<leader>q", group = " Quickfix" },
  { "<leader>qo", desc = "Open quickfix" },
  { "<leader>qc", desc = "Close quickfix" },
  { "<leader>qn", desc = "Next item" },
  { "<leader>qp", desc = "Previous item" },

  -- Move/Swap operations
  { "<leader>m", group = " Move/Swap" },
  { "<leader>ma", desc = "Swap next argument" },
  { "<leader>mf", desc = "Swap next function" },
  { "<leader>mc", desc = "Swap next class" },
  { "<leader>MA", desc = "Swap previous argument" },
  { "<leader>MF", desc = "Swap previous function" },
  { "<leader>MC", desc = "Swap previous class" },

  -- Join/Split operations (treesj)
  { "<leader>j", desc = "Toggle join/split" },
  { "<leader>jj", desc = "Join block" },
  { "<leader>js", desc = "Split block" },

  -- Todo comments
  { "<leader>to", group = "+todo" },
  { "<leader>toq", desc = "Todo quickfix" },
  { "<leader>tol", desc = "Todo location list" },

  -- Other leader mappings
  { "<leader>[", desc = "Toggle undotree" },
  { "<leader>]", desc = "Toggle outline" },
  { "<leader>x", desc = "Toggle terminal" },

  -- ══════════════════════════════════════════════════════════
  -- NON-LEADER KEYBINDINGS
  -- ══════════════════════════════════════════════════════════

  -- Goto operations (g prefix)
  { "g", group = "+goto" },
  { "gd", desc = "Go to definition" },
  { "gY", desc = "Go to type definition" },
  { "g/", desc = "Instant ripgrep search" },
  { "g?", desc = "Print search matches count" },
  { "gm", desc = "Jump to nearest matching block" },

  -- Previous operations ([ prefix)
  { "[", group = "+prev" },
  { "[d", desc = "Prev diagnostic" },
  { "[E", desc = "Prev error" },
  { "[c", desc = "Prev git hunk" },
  { "[m", desc = "Prev function start" },
  { "[M", desc = "Prev function end" },
  { "[[", desc = "Prev class start" },
  { "[f", desc = "Prev function start" },
  { "[a", desc = "Prev argument" },

  -- Next operations (] prefix)
  { "]", group = "+next" },
  { "]d", desc = "Next diagnostic" },
  { "]E", desc = "Next error" },
  { "]c", desc = "Next git hunk" },
  { "]m", desc = "Next function start" },
  { "]M", desc = "Next function end" },
  { "]]", desc = "Next class start" },
  { "]f", desc = "Next function start" },
  { "]a", desc = "Next argument" },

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
  { "ah", desc = "around git hunk", mode = { "o", "x" } },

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

  -- ══════════════════════════════════════════════════════════
  -- MISC OPERATIONS
  -- ══════════════════════════════════════════════════════════

  { "K", desc = "Hover documentation" },
  { "Y", desc = "Yank to end of line" },
  { "M", desc = "Split line at cursor" },
  { "-", desc = "Open parent directory (oil)" },
}
