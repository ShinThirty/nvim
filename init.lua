IS_WINDOWS = vim.fn.has("win32") == 1

-- `tree-sitter build` defaults to MSVC's cl.exe on Windows; compile parsers with
-- MinGW gcc (scoop's mingw) instead, so Visual Studio isn't needed
if IS_WINDOWS then
  vim.env.CC = "gcc"
end

-- Configuration files
require "user.autocmds"
require "user.options"
require "user.utils"
require "user.mappings"
require "user.plugins"
require "user.qfloc"
