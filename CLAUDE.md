# CLAUDE.md - Neovim Configuration

## Overview

Personal neovim configuration. Cross-platform (macOS, Arch Linux, Windows). This is a git submodule of the parent dotfiles repo.

## Structure

- `init.lua` - Entry point, sets `IS_WINDOWS` global, loads: autocmds -> options -> utils -> mappings -> plugins
- `lua/user/globals.lua` - Shared constants (paths, LSP servers, formatters, linters — platform-conditional)
- `lua/user/options.lua` - Vim options (includes persistent undo setup)
- `lua/user/autocmds.lua` - Autocommands (project root detection, title, reload on change, etc.)
- `lua/user/utils.lua` - Utility functions (open, set_title — cross-platform)
- `lua/user/mappings.lua` - Cross-platform and Windows-specific keymaps (open URL/repo, Explorer)
- `lua/user/plugins/init.lua` - Plugin declarations (lazy.nvim)
- `lua/user/plugins/config/` - Per-plugin configuration files
- `lua/user/plugins/config/others.lua` - Small plugin configs grouped together
- `plugin/` - Lua keymaps and options organized by category (colors, diff, folding, git, search, window, yank, etc.)
- `ginit.vim` - GUI-specific settings (font)

## Key conventions

- **Theme**: gruvbox.nvim (gruvbox dark hard, transparent mode)
- **Plugin manager**: lazy.nvim, plugins declared in `plugins/init.lua`, configs in `plugins/config/`
- **Cross-platform**: `IS_WINDOWS` global set in `init.lua`, used to gate platform-specific behavior
- **Snacks.nvim**: Primary UI framework — picker, dashboard, notifier, terminal, indent, toggles, and more
- **Which-key**: All keymaps documented in `plugins/config/which-key.lua` — update it when adding/changing keymaps
- **LSP servers**: Declared in `globals.lua` (platform-conditional), installed by mason.nvim, configured in `plugins/config/lspconfig/`. Also on mason-tool-installer's list, since mason-lspconfig never updates them
- **Treesitter parsers**: Auto-installed on first FileType via tree-sitter-manager (`auto_install = true`); `lua`/`vim`/`vimdoc` ensured at startup
- **Keymaps**: Lua keymaps in plugin config files, `mappings.lua`, and `plugin/*.lua`
- **Text objects**: mini.ai (entire buffer, indent, argument)
- **Session management**: persistence.nvim (`<leader>S` namespace). The cwd follows each file's project root, so `autocmds.lua` saves the session under the first project entered (or the restored one's) instead
- **Diagnostics/LSP/Outline/Quickfix**: trouble.nvim (replaces aerial, glance, bqf)
- **Search and replace**: grug-far.nvim (`<leader>fR`)
- **Diff review and git history**: codediff.nvim (`<leader>GD`); it downloads its native diff library on first use and after updates
- **Markdown rendering**: render-markdown.nvim
- **Icons**: mini.icons (with nvim-web-devicons compatibility shim)
- **Folding**: nvim-ufo (treesitter/indent providers, modern fold rendering)
- **Formatting**: conform.nvim (on save), formatters declared in `globals.lua`, installed by mason-tool-installer
- **Linting**: nvim-lint, linters declared in `globals.lua`, installed by mason-tool-installer
- **Lua LSP**: lazydev.nvim
- **Go**: gopls, conform's goimports and gofumpt, nvim-lint's golangci-lint (on read and save, as it lints the files on disk), and nvim-dap-go (`<leader><leader>dt`). The tools are the parent repo's Brewfile `go` lines rather than mason's, since `go install` rebuilds them with each new Go; each is used only where it's installed

## Platform-specific gating

- **Windows-only**: `powershell_es` LSP server, Explorer keymap, `CC=gcc` in `init.lua` (tree-sitter parser builds use MinGW gcc, not MSVC's `cl.exe`)
- **Unix-only**: nvim-dap and nvim-dap-go, and the `bashls` and `vtsls` LSP servers
- **No clipboard tool** (no `$DISPLAY` or `$WAYLAND_DISPLAY`, off macOS and Windows, as over ssh): `plugin/yank.lua` sends yanks to the terminal as OSC 52
- **Cross-platform**: Everything else (treesitter, snacks, cmp, gitsigns, conform, etc.)

## Submodule notes

- This is a git submodule — commits must happen inside this directory
- Do not specify `-c user.name` or `-c user.email` when committing — the machine's git config already has the correct credentials

## Adding a new plugin

1. Add the plugin spec to `lua/user/plugins/init.lua`
2. Create config file at `lua/user/plugins/config/<name>.lua` (or add to `others.lua` if small)
3. Add keymap descriptions to `lua/user/plugins/config/which-key.lua`
4. If platform-specific, use `cond = not IS_WINDOWS` or `cond = IS_WINDOWS` in the lazy spec
