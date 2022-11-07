" Substitute operator
nmap <leader>r <Plug>(SubversiveSubstitute)
xmap <leader>r <Plug>(SubversiveSubstitute)
nmap <leader>rr <Plug>(SubversiveSubstituteLine)
nmap <leader>R <Plug>(SubversiveSubstituteToEndOfLine)

" Range substitute operator with vim-abolish
nmap <leader>s <Plug>(SubversiveSubvertRange)
xmap <leader>s <Plug>(SubversiveSubvertRange)
nmap <leader>ss <Plug>(SubversiveSubvertWordRange)

" Range substitute operator with content from default register with vim-abolish
nmap <leader>ns <Plug>(SubversiveSubvertRangeNoPrompt)
xmap <leader>ns <Plug>(SubversiveSubvertRangeNoPrompt)
nmap <leader>nss <Plug>(SubversiveSubvertWordRangeNoPrompt)

" Range substitute operator with confirmation
nmap <leader>cs <Plug>(SubversiveSubstituteRangeConfirm)
xmap <leader>cs <Plug>(SubversiveSubstituteRangeConfirm)
nmap <leader>css <Plug>(SubversiveSubstituteWordRangeConfirm)

" Range substitute operator with content from default register and confirmation
nmap <leader>ncs <Plug>(SubversiveSubstituteRangeNoPromptConfirm)
xmap <leader>ncs <Plug>(SubversiveSubstituteRangeNoPromptConfirm)
nmap <leader>ncss <Plug>(SubversiveSubstituteWordRangeNoPromptConfirm)
