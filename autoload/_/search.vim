" To be used as operatorfunc
function! _#search#search_from_textobj(type) abort
  if a:type ==# 'char'
    normal! mG
    normal! `[v`]
    FzfLua grep_visual
  endif
endfunction
