" Substitute operator
nmap <leader>r <Plug>(SubversiveSubstitute)
xmap <leader>r <Plug>(SubversiveSubstitute)
nmap <leader>rr <Plug>(SubversiveSubstituteLine)
nmap <leader>R <Plug>(SubversiveSubstituteToEndOfLine)

" Range substitute operator
nmap <leader>s <Plug>(SubversiveSubstituteRange)
xmap <leader>s <Plug>(SubversiveSubstituteRange)
nmap <leader>ss <Plug>(SubversiveSubstituteWordRange)

" Range substitute operator with content from default register
nmap <leader>ns <Plug>(SubversiveSubstituteRangeNoPrompt)
xmap <leader>ns <Plug>(SubversiveSubstituteRangeNoPrompt)
nmap <leader>nss <Plug>(SubversiveSubstituteWordRangeNoPrompt)

" Range substitute operator with confirmation
nmap <leader>cs <Plug>(SubversiveSubstituteRangeConfirm)
xmap <leader>cs <Plug>(SubversiveSubstituteRangeConfirm)
nmap <leader>css <Plug>(SubversiveSubstituteWordRangeConfirm)

" Range substitute operator with content from default register and confirmation
nmap <leader>ncs <Plug>(SubversiveSubstituteRangeNoPromptConfirm)
xmap <leader>ncs <Plug>(SubversiveSubstituteRangeNoPromptConfirm)
nmap <leader>ncss <Plug>(SubversiveSubstituteWordRangeNoPromptConfirm)
