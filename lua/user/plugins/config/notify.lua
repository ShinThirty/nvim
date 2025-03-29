local notify = require "notify"

notify.setup {
  merge_duplicates = true,
  render = "minimal",
  stages = "static",
}

vim.notify = notify
