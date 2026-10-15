" nvim-qt: :GuiFont reaches the GUI at once. A plain `set guifont` can arrive
" after nvim-qt has written its own default font back into the option, which
" happens every time when it starts in its own folder, as the Start menu does
if exists(':GuiFont')
  GuiFont FantasqueSansM Nerd Font Mono:h16
else
  set guifont=FantasqueSansM\ Nerd\ Font\ Mono:h16
endif
