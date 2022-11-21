" Change highlight groups for diff mode
hi! clear DiffChange
hi! clear DiffText
hi! clear DiffAdd
hi! clear DiffDelete

" Do not highlight changed line, highlight only changed text within a line
hi! link DiffChange NONE
hi! DiffText ctermbg=208 guibg=#fe8019 ctermfg=233 guifg=#141617
hi! DiffAdd ctermfg=108 guifg=#8ec07c
hi! DiffDelete ctermfg=167 guifg=#fb4934 guibg=#141617 ctermbg=233

" Customize fzf colors to match your color scheme
" - fzf#wrap translates this to a set of `--color` options
let g:fzf_colors =
      \ { 'fg':      ['fg', 'Normal'],
      \ 'preview-bg': ['bg', 'TerminalArgonaut'],
      \ 'bg':      ['bg', 'Normal'],
      \ 'hl':      ['fg', 'Comment'],
      \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
      \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
      \ 'hl+':     ['fg', 'Statement'],
      \ 'info':    ['fg', 'PreProc'],
      \ 'border':  ['fg', 'Ignore'],
      \ 'prompt':  ['fg', 'Conditional'],
      \ 'pointer': ['fg', 'Exception'],
      \ 'marker':  ['fg', 'Keyword'],
      \ 'spinner': ['fg', 'Label'],
      \ 'header':  ['fg', 'Comment'] }
