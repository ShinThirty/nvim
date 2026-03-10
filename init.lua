IS_WINDOWS = vim.fn.has("win32") == 1

-- Configuration files
require "user.autocmds"
require "user.options"
require "user.utils"
require "user.mappings"
require "user.plugins"
require "user.qfloc"
