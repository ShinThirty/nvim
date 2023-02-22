-- 'andymass/vim-matchup', even better % navigate and highlight matching words
-- Modern matchit and matchparen replacement

-- Do not show matching paren in a popup window or status line
vim.g.matchup_matchparen_offscreen = {}

-- NOTE: disabled this, because cannot get it work
vim.g.matchup_transmute_enabled = 0

-- Do not go beyond +-200 lines around when search for a match to highlight it
vim.g.matchup_matchparen_stopline = 200

-- Use deferred highlighting to avoid flickering in Insert mode
-- Set low timeout. Stop highlighting if timeout is elapsed
vim.g.matchup_matchparen_deferred = 1
vim.g.matchup_matchparen_timeout = 100

-- Disable highlighting matches when popup menu is ON
vim.g.matchup_matchparen_pumvisible = 0

-- Enable 'cs%', 'ds%' mappings similar to 'vim-surround' plugin
-- Change detected match pair to another type of parens/braces.
vim.g.matchup_surround_enabled = 1

-- When disabled, do not fallback to Vim's native matchit plugin
vim.b.matchup_matchparen_fallback = 0

-- In HTML, highlight only tagname itself except attributes
vim.g.matchup_matchpref = { html = { tagnameonly = 1 } }

-- Jump into mathcit nearest block (use gm instead of z%)
-- This follows the spirit of using 'g{X}' mappings to jump somewhere
vim.keymap.set({ "n", "x" }, "gm", "<Plug>(matchup-z%)", { remap = true })

-- Text objects. Use im/am instead of i%/a% ('m' stands for [m]atchit)
vim.keymap.set({ "x", "o" }, "am", "a%", { remap = true })
vim.keymap.set({ "x", "o" }, "im", "i%", { remap = true })

-- Toggle highlighting matching parens
local function toggleMatchParens()
  if vim.g.matchup_matchparen_enabled ~= 0 then
    vim.api.nvim_command "NoMatchParen"
    vim.api.nvim_command [[echo "[vim-matchup]: Highlight Disabled"]]
  else
    vim.api.nvim_command "DoMatchParen"
    vim.api.nvim_command [[echo "[vim-matchup]: Highlight Enabled"]]
  end
end
vim.keymap.set("n", "<leader>tm", toggleMatchParens)
