" tagbar configurations
nnoremap <silent> <leader>] :TagbarToggle<CR>
nnoremap t] :call tagbar#jumpToNearbyTag(1, 'nearest', 's')<CR>
nnoremap t[ :call tagbar#jumpToNearbyTag(-1, 'nearest', 's')<CR>
