" Run 'after/colors/{colorscheme}.vim' for color scheme configuration
" This file would run after 'colorscheme <scheme>' command
augroup colorscheme_user
  autocmd!
  autocmd ColorScheme * execute 'runtime after/colors/'. expand('<amatch>') .'.vim'
augroup END

" Use 24-bit true colors
if (has('termguicolors'))
  set termguicolors
endif

if &term =~? '256color'
  " disable Background Color Erase (BCE) so that color schemes
  " render properly when inside 256-color tmux and GNU screen.
  " see also http://snk.tuxfamily.org/log/vim-256color-bce.html
  set t_ut=
endif
