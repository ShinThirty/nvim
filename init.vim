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
let mapleader = " "
noremap <C-h> <C-w>h
noremap <C-j> <C-w>j
noremap <C-k> <C-w>k
noremap <C-l> <C-w>l
noremap <leader>sv :source $MYVIMRC<CR>:exe ":echo 'Configuration is reloaded'"<CR>

" in case you forgot to sudo
cnoremap w!! %!sudo tee > /dev/null %

" fdoc is yaml
autocmd BufRead,BufNewFile *.fdoc set filetype=yaml

" md is markdown
autocmd BufRead,BufNewFile *.md set filetype=markdown
autocmd BufRead,BufNewFile *.md set spell

" gitconfig is gitconfig
autocmd BufRead,BufNewFile gitconfig set filetype=gitconfig

" automatically rebalance windows on vim resize
autocmd VimResized * :wincmd =

" don't copy the contents of an overwritten selection.
vnoremap p "_dP

" highlighted yank
au TextYankPost * silent! lua vim.highlight.on_yank { higroup = "IncSearch", timeout = 1000 }

" include impatient
lua require('impatient')
