scriptencoding utf-8

" basic configurations
set clipboard=unnamed                                        " yank and paste with the system clipboard
set cursorline
set completeopt=menu,menuone,noselect
set directory-=.                                             " don't store swapfiles in the current directory
set expandtab                                                " expand tabs to spaces
set ignorecase                                               " case-insensitive search
set list                                                     " show trailing whitespace
set listchars=tab:▸\ ,trail:▫,nbsp:+
set number                                                   " show line numbers
set scrolloff=3                                              " show context above/below cursorline
set shiftwidth=2                                             " normal mode indentation commands use 2 spaces
set smartcase                                                " case-sensitive search if any caps
set softtabstop=2                                            " insert mode tab and backspace use 2 spaces
set tabstop=8                                                " actual tabs occupy 8 characters
set termguicolors
set updatetime=100
set wildignore=log/**,node_modules/**,target/**,tmp/**,*.rbc
set wildmode=longest,list,full

" keyboard shortcuts
let mapleader = ' '
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
inoremap <C-h> <C-\><C-N><C-w>h
inoremap <C-j> <C-\><C-N><C-w>j
inoremap <C-k> <C-\><C-N><C-w>k
inoremap <C-l> <C-\><C-N><C-w>l
nnoremap <leader><leader>v :source $MYVIMRC<CR>:exe ":echo 'Configuration is reloaded'"<CR>

" embedded terminal configurations
augroup terminal_config
  autocmd!
  autocmd TermOpen * startinsert
  autocmd TermOpen * setlocal statusline=%{b:term_title}
  autocmd TermOpen * setlocal nonumber
  autocmd TermClose * if !v:event.status | exe 'bdelete! '..expand('<abuf>') | endif
augroup END
tnoremap <Esc> <C-\><C-N>
tnoremap <C-h> <C-\><C-N><C-w>h
tnoremap <C-j> <C-\><C-N><C-w>j
tnoremap <C-k> <C-\><C-N><C-w>k
tnoremap <C-l> <C-\><C-N><C-w>l
tnoremap <expr> <C-R> '<C-\><C-N>"'.nr2char(getchar()).'pi'

" in case you forgot to sudo
cnoremap w!! %!sudo tee > /dev/null %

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

augroup window_size_adjustment
  autocmd!

  " automatically rebalance windows on vim resize
  autocmd VimResized * :wincmd =
augroup END

" don't copy the contents of an overwritten selection.
vnoremap p "_dP

" highlighted yank
au TextYankPost * silent! lua vim.highlight.on_yank { higroup = "IncSearch", timeout = 1000 }

" include impatient
lua require('impatient')
