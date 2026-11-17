-- Disable builtin vim plugins
local disabled_built_ins = {
  "netrw",
  "netrwPlugin",
  "gzip",
  "zip",
  "zipPlugin",
  "tar",
  "tarPlugin",
  "matchit",
}

for _, plugin in pairs(disabled_built_ins) do
  vim.g["loaded_" .. plugin] = 1
end

-- Disable python3 provider
vim.g.loaded_python3_provider = 0

-- Disable perl provider
vim.g.loaded_perl_provider = 0

-- Disable ruby provider
vim.g.loaded_ruby_provider = 0

-- Disable node provider
vim.g.loaded_node_provider = 0

-- Map leader key to space
vim.g.mapleader = " "

-- Embedded terminal mappings
vim.keymap.set("t", "<Esc>", [[<C-\><C-N>]])
vim.keymap.set("t", [[<C-R>]], [['<C-\><C-N>"'.nr2char(getchar()).'pi']], { expr = true })

-- Persistent undo, in stdpath("state")/undo
vim.opt.undofile = true

-- Syntax-highlighted foldtext (Neovim 0.10+)
vim.opt.foldtext = ""
vim.opt.fillchars:append { fold = " " }

