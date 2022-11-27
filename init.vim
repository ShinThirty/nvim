" basic configurations
set directory-=.                                             " don't store swapfiles in the current directory

" keyboard shortcuts
let mapleader = ' '
nnoremap <leader><leader>v :source $MYVIMRC<CR>:exe ":echo 'Configuration is reloaded'"<CR>

" embedded terminal configurations
augroup terminal_config
  autocmd!
  autocmd TermOpen * setlocal statusline=%{b:term_title}
  autocmd TermOpen * setlocal nonumber
  autocmd TermClose * if !v:event.status | exe 'bdelete! '..expand('<abuf>') | endif
augroup END
tnoremap <Esc> <C-\><C-N>
tnoremap <expr> <C-R> '<C-\><C-N>"'.nr2char(getchar()).'pi'

augroup ftdetect_general
  autocmd!

  " fdoc is yaml
  autocmd BufRead,BufNewFile *.fdoc set filetype=yaml

  " md is markdown
  autocmd BufRead,BufNewFile *.md set filetype=markdown
  autocmd BufRead,BufNewFile *.md set spell

  " gitconfig is gitconfig
  autocmd BufRead,BufNewFile gitconfig set filetype=gitconfig
augroup END

" disable netrw
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

" include impatient
lua require('impatient')
