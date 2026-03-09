# CLAUDE.md - Neovim Configuration

## Overview

Personal neovim configuration. This is a git submodule of the parent dotfiles repo.

## Structure

- `init.lua` - Entry point, loads: autocmds -> options -> utils -> plugins
- `lua/user/globals.lua` - Shared constants (paths, treesitter parsers, LSP servers)
- `lua/user/options.lua` - Vim options
- `lua/user/autocmds.lua` - Autocommands
- `lua/user/utils.lua` - Utility functions
- `lua/user/plugins/init.lua` - Plugin declarations (lazy.nvim)
- `lua/user/plugins/config/` - Per-plugin configuration files
- `lua/user/plugins/config/others.lua` - Small plugin configs grouped together
- `plugin/` - Vimscript keymaps organized by category (colors, diff, folding, git, search, window, yank, etc.)
- `after/colors/gruvbox-baby.vim` - Gruvbox theme overrides

## Key conventions

- **Theme**: gruvbox-baby (gruvbox dark hard)
- **Plugin manager**: lazy.nvim, plugins declared in `plugins/init.lua`, configs in `plugins/config/`
- **Snacks.nvim**: Primary UI framework — picker, dashboard, notifier, terminal, indent, dim, scroll, toggles, and more
- **Which-key**: All keymaps documented in `plugins/config/which-key.lua` — update it when adding/changing keymaps
- **LSP servers**: Declared in `globals.lua`, configured in `plugins/config/lspconfig/`
- **Treesitter parsers**: Declared in `globals.lua`
- **Keymaps**: Lua keymaps in plugin config files, vimscript keymaps in `plugin/*.vim`

## Submodule notes

- This is a git submodule — commits must happen inside this directory
- Parent repo may lack git credentials — use `git format-patch` to generate patches
- Git identity not inherited from parent — pass `-c user.name/email` when committing

## Adding a new plugin

1. Add the plugin spec to `lua/user/plugins/init.lua`
2. Create config file at `lua/user/plugins/config/<name>.lua` (or add to `others.lua` if small)
3. Add keymap descriptions to `lua/user/plugins/config/which-key.lua`
