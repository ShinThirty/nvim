let g:vim_textobj_parameter_mapping = 'a'
let g:pastedtext_select_key = 'iP'

augroup textobj_sentence
  autocmd!
  autocmd FileType markdown call textobj#sentence#init()
  autocmd FileType textile call textobj#sentence#init()
augroup END

augroup textobj_quote
  autocmd!
  autocmd FileType markdown call textobj#quote#init({'educate': 0})
  autocmd FileType textile call textobj#quote#init({'educate': 0})
  autocmd FileType text call textobj#quote#init({'educate': 0})
augroup END

map <silent> <leader>qc <Plug>ReplaceWithCurly
map <silent> <leader>qs <Plug>ReplaceWithStraight
map <silent> <leader>Sq <Plug>SurroundWithDouble
map <silent> <leader>SQ <Plug>SurroundWithSingle
