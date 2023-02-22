if exists('g:__loaded_yank')
  finish
endif
let g:__loaded_yank = 1

" Extend built-in clipboard functionality with these plugins:
" - https://github.com/svermeulen/vim-subversive
" - https://github.com/svermeulen/vim-yoink

" always use system clipboard as unnamed register
" Detect when system clipboard changes and sync it with yank unnamed register
set clipboard=unnamed,unnamedplus

" Normalize Y behavior to yank till the end of line
nnoremap Y y$
