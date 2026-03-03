local global_utils = require "user.utils"
local utils = require "user.plugins.config.telescope.utils"
local file_sorter = utils.file_sorter
local dropdown = utils.dropdown

-- Custom telescope pickers
local M = {}

-- Reload lua modules using Telescope
-- taken and modified from:
-- https://ustrajunior.com/posts/reloading-neovim-config-with-telescope/
M.reload_modules = function()
  local actions_state = require "telescope.actions.state"
  local cwd = require("user.globals").config_path .. "\\lua\\"

  local opts = {
    cwd = cwd,
    prompt_title = "Reload Neovim Modules",
    -- Only show lua files
    sorter = file_sorter { "%.lua$" },
    attach_mappings = function(prompt_bufnr, map)
      -- Reload module
      local reload_module_map = function(should_close)
        local entry = actions_state.get_selected_entry()
        -- Append cwd to entry value (due to smart display mode)
        -- Remove leading ".\"
        local name = global_utils.get_module_name(cwd .. entry.value:gsub("^%.\\", ""))

        if should_close then require("telescope.actions").close(prompt_bufnr) end

        -- Reload filename
        global_utils.plenary_reload(name)
        -- Print filename
        vim.notify(("%s Reloaded."):format(name), vim.log.levels.INFO)
      end

      -- Map <Enter> to reload module
      require("telescope.actions.set").select:replace(function() reload_module_map(true) end)
      -- Map <C-r> to reload module
      map("i", "<C-r>", function() reload_module_map() end)

      return true
    end,
  }

  require("telescope.builtin").find_files(opts)
end

-- Fall back to find_files if not a git directory
M.git_or_find = function()
  local opts = dropdown { prompt_title = "Find Files" }
  local ok = pcall(require("telescope.builtin").git_files, opts)
  if not ok then require("telescope.builtin").find_files(opts) end
end

M.my_git_status = function(opts)
  opts = opts or {}
  opts.git_icons = {
    added = "",
    changed = "",
    copied = "C",
    renamed = "",
    unmerged = "",
    untracked = "",
    deleted = "✖",
  }

  require("telescope.builtin").git_status(opts)
end

M.frecency = function()
  local opts = dropdown { prompt_title = "Recent Files" }
  require("telescope.builtin").oldfiles(opts)
end

return M
