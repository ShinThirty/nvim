if exists('g:__loaded_line_manipulation')
  finish
endif
let g:__loaded_line_manipulation = 1

" Split line
nnoremap <silent> M :call <SID>SplitLine()<CR>

function s:SplitLine()
  " Do a split
  exe "normal! i\<CR>\<ESC>"

  " Remember position and last search expression
  normal! mw
  let _s = @/

  " Remove any trailing whitespace characters from the line above
  silent! -1 s/\v +$//

  " Restore last search expression
  nohlsearch
  let @/ = _s

  " Restore cursor position
  normal! `w
endfunction
