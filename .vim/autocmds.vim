" Autocmds configuration

" Jump to previous position when opening a file
" https://stackoverflow.com/questions/774560/in-vim-how-do-i-get-a-file-to-open-at-the-same-line-number-i-closed-it-at-last
if has("autocmd")
    au BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$")
                \| exe "normal! g`\"" | endif
endif

" Auto-reload file when it changes externally
" https://vi.stackexchange.com/a/13092
au FocusGained,BufEnter * :checktime

" Toggle line numbers with relative numbers
function! ToggleLineNumbers()
    if !exists('g:ToggleLineNumbersAutoGroupMarker')
	let g:ToggleLineNumbersAutoGroupMarker = 1
    endif

    " Enable if the group was previously disabled
    if (g:ToggleLineNumbersAutoGroupMarker == 1)
	let g:ToggleLineNumbersAutoGroupMarker = 0

	setlocal nu rnu

	" actual augroup
	augroup numbertoggle
	    autocmd!
	    autocmd BufEnter,FocusGained,InsertLeave * set relativenumber
	    autocmd BufLeave,FocusLost,InsertEnter   * set norelativenumber
	augroup END
    else    " Clear the group if it was previously enabled
	let g:ToggleLineNumbersAutoGroupMarker = 1

	" resetting the augroup
	augroup numbertoggle
	    autocmd!
	augroup END
	setlocal nonu nornu
    endif
endfunction

call ToggleLineNumbers()

function s:CallableToggleLineNumbers()
    setlocal nonu nornu
    call ToggleLineNumbers()
endfunction
com! ToggleLineNumbers call s:CallableToggleLineNumbers()

" Customize colors on color scheme change
augroup OnColorScheme
	autocmd!
	autocmd ColorScheme,BufEnter,BufWinEnter * call CustomizeColors()
augroup END

" Persistent folds
" https://til.hashrocket.com/posts/17c44eda91-persistent-folds-between-vim-sessions
augroup AutoSaveFolds
  autocmd!
  autocmd BufWinLeave * silent! mkview
  autocmd BufWinEnter * silent! loadview
augroup END

" Delete trailing white space on save
" Stolen from https://github.com/nickmahd/.vim/blob/master/vimrc in Jan 2020
fun! CleanExtraSpaces()
    let save_cursor = getpos(".")
    let old_query = getreg('/')
    silent! %s/\s\+$//e
    call setpos('.', save_cursor)
    call setreg('/', old_query)
endfun
if has("autocmd")
    autocmd BufWritePre *.txt,*.js,*.py,*.wiki,*.sh,*.coffee,*.cpp :call CleanExtraSpaces()
endif

" Revert to original cursor setting on VimLeave
autocmd VimLeave * set guicursor=a:ver25-blinkwait700-blinkon400-blinkoff250-Cursor/lCursor

" Clear search highlights on startup
noh