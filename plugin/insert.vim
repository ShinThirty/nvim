if exists('g:__loaded_insert')
  finish
endif
let g:__loaded_insert = 1

" When pasting from clipboard, Vim acts as though each character has been typed by hand.
" "set paste" option turns off Insert mode mappings and autoindentation, so text is pasted verbatim, and is not reindented. No formatting is done
nnoremap <silent> <leader>tp :set paste!<CR>
set pastetoggle=<F11>

" Tweak autocompletion behavior for <C-n>/<C-p> in insert mode
" Default is ".,w,b,u,t,i" without "i", where:
" . - scan current buffer. Same to invoking <C-x><C-n> individually
" w - buffers in other windows
" b - loaded buffers in buffer list
" u - unloaded buffers in buffer list
" t - tags. Same to invoking <C-x><C-]> individually
" i - included files. We don't need this.
" kspell, when spell check is active, use words from spellfiles
set complete-=i
set complete+=kspell

" Like smartcase, but for completion
set infercase

" Drop into insert mode on Backspace
nnoremap <BS> i<BS>

" In Insert mode, treat paste as a separate undoable operation
" Which can be undone with '<C-o>u'
inoremap <C-r> <C-g>u<C-r>

" <C-v>v, paste verbatim, by entering Paste mode
" Treat paste as a separate undoable operation
imap <C-v>v <C-g>u<F11><C-r>*<F11>

" <C-v>p, paste with formatting, due to 'g:yoinkAutoFormatPaste=1'
inoremap <C-v>p <ESC>pi
inoremap <C-v>P <ESC>Pi

" Retain original <C-v> behavior, insert character by code
" 'c' for character
inoremap <C-v>c <C-v>

" Insert digraph, 'd' for digraph
inoremap <C-v>d <C-k>
