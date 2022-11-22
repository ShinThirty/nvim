if exists('g:__loaded_git')
  finish
endif
let g:__loaded_git = 1

" Customize the options used by 'git log':
let g:fzf_commits_log_options = '--graph --color=always --format="%C(yellow)%h%C(reset) %C(cyan)%d%C(reset) %s %C(240)%cr%C(reset)"'
let g:__fzf_commits_log_options = g:fzf_commits_log_options

" Open diffs in a new tab
" NOTE: this overwrites old deprecated :Gdiff command from vim-fugitive
command! -nargs=* Gdiff tabedit % | Gvdiffsplit <args>
command! -nargs=* GdiffUpstream tabedit % | exe "Gdiffsplit ".system("git merge-base HEAD $REVIEW_UPSTREAM")

" Git status
nnoremap <silent> <leader>Gs :Git<CR>
nnoremap <silent> <leader>GS :FzfLua git_files<CR>

" Git log (reachable from HEAD, --all commits, only commits that affect current file)
nnoremap <silent> <leader>Glo :FzfLua git_commits<CR>
nnoremap <silent> <leader>Gla :call <SID>FzfAllCommits()<CR>
nnoremap <silent> <leader>Glb :FzfLua git_bcommits<CR>

" Load file snapshots from previous revisions into a loclist
nnoremap <silent> <leader>Gh :0Gclog<CR>
vnoremap <silent> <leader>Gh :Gclog<CR>

" Return to working tree version from blob/blame/log
" Toggle between index and working tree version
nnoremap <silent> <leader>Ge :Gedit<CR>

" Git blame
nnoremap <silent> <leader>Gb :Git blame<CR>

" Diff (vs working tree, vs ancestor commit, vs HEAD)
" NOTE: use :Gedit | GdiffTab HEAD, to compare index vs HEAD
nnoremap <silent> <leader>Gdw :Gdiff<CR>
nnoremap <silent> <leader>Gd~ :Gdiff !~<CR>
nnoremap <silent> <leader>Gdh :Gdiff HEAD<CR>

" Undo changes in working tree
nnoremap <silent> <leader>Gu :Gread<CR>

augroup aug_git_integration
  au!

  " Show Fugitive status window in separate tab
  autocmd BufEnter */.git/index
        \ if !exists('b:created') && get(b:, 'fugitive_type', '') == 'index' |
        \   let b:created = 1 |
        \   wincmd T |
        \ endif

  " Collapse status window when viewing diff or editing commit message
  autocmd BufLeave */.git/index call _#fugitive#OnStatusBufferEnterOrLeave(0)
  autocmd BufEnter */.git/index call _#fugitive#OnStatusBufferEnterOrLeave(1)

  " Delete fugitive buffers automatically on leave
  autocmd BufReadPost fugitive://* set bufhidden=wipe
augroup END

" Show all commits (e.g git log --all) by changing log options for the duration of the command
function! s:FzfAllCommits()
  let g:fzf_commits_log_options .= ' --all'
  FzfLua git_commits
  let g:fzf_commits_log_options = g:__fzf_commits_log_options
endfunction
