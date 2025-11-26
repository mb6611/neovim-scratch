" Custom functions

" Show documentation in preview window
function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  else
    call CocAction('doHover')
  endif
endfunction

" Check if backspace should be used for completion
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Find diff with saved version
function! s:DiffWithSaved()
    let filetype=&ft
    diffthis
    vnew | r # | normal! 1Gdd
    diffthis
    exe "setlocal bt=nofile bh=wipe nobl noswf ro ft=" . filetype
endfunction
com! DiffSaved call s:DiffWithSaved()

" Note mode - sets up markdown editing environment
function! s:Note()
    setlocal spell
    setlocal syntax=markdown
    inoremap jf <Esc>
    "ZenMode
    call ToggleLineNumbers()
    setlocal nonu nornu
endfunction
com! Note call s:Note()

" Additional commands
command Tail call CocAction('extensionStats')
command COLH ColorHighlight
command COLC ColorClear
