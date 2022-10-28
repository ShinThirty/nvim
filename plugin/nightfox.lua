require('nightfox').init({
  dim_inactive = true,
  styles = {
    comments = "italic",
    keywords = "bold",
    types = "italic,bold",
  },
})

vim.cmd("colorscheme nightfox")
