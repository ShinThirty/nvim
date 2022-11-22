if exists('g:__loaded_formatting')
  finish
endif
let g:__loaded_formatting = 1

" Whitespace and tabs
" - tabstop, width of a tab chracter
" - expandtab, cause spaces to be used instead of tabs
" - softtabstop, number of spaces inserted by Tab when expandtab is on.
" - shiftwidth, number of spaces to insert/remove for indentation at the BOL (only used for >>)
" Local ftplugin settings usually override these global ones
set tabstop=2 shiftwidth=2 softtabstop=-1 expandtab

" Preserve the same level of indentation each time we create a new line in Insert mode.
" Also, do smart autoindenting when starting a new line.
set smartindent

" Use soft wraps
" Limitation: you cannot have soft wrap at specified line width (textwidth is responsible for hard wraps). The only workaround is to limit the width of the window using "set columns = 80"
set wrap

" Toggle wrap
nnoremap <leader>tw :<C-u>setl wrap!<CR>

" no octal numbering for <C-A> and <C-X>
set nrformats-=octal
