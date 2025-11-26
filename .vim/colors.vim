" Colors and colorscheme configuration

" Customize colors function (must be defined before colorscheme is set)
" fix neovim's weird highlight (https://github.com/neovim/neovim/issues/9019#issuecomment-521532103)
function! CustomizeColors()
	if has('guirunning') || has('termguicolors')
		let cursorline_gui=''
		let cursorline_cterm='ctermfg=white'
	else
		let cursorline_gui='guifg=white'
		let cursorline_cterm=''
	endif
	exec 'hi CursorLine ' . cursorline_gui . ' ' . cursorline_cterm
endfunction

" Function to set opacity
function! SetOpa()
    hi! NonText ctermbg=NONE guibg=NONE guifg=NONE ctermfg=NONE
    hi! Normal ctermbg=NONE guibg=NONE
endfunction
command OP call SetOpa()

" Force vim to use true colors
let &t_8f="\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b="\<Esc>[48;2;%lu;%lu;%lum"
set termguicolors

" Colorscheme (triggers autocmd that calls CustomizeColors)
colorscheme dark_purple

" Highlight customizations
hi Comment gui=NONE

" Allow opacity to work in alacritty
hi! Normal ctermbg=NONE guibg=NONE
hi! NonText ctermbg=NONE guibg=NONE guifg=NONE ctermfg=NONE

" Background
set background=dark

" Airline theme
let g:airline_theme='base16_gruvbox_dark_hard'
let g:airline#extensions#whitespace#enabled = 0
let g:airline#extensions#branch#enabled = 1

" Gruvbox settings (if using gruvbox colorscheme)
let g:gruvbox_sign_column= 'bg0'
let g:gruvbox_contrast_dark = 'hard'

" Markdown highlighting
highlight htmlBold gui=bold guifg=#fabd2f ctermfg=124
highlight htmlItalic gui=italic guifg=#ff8700 ctermfg=214
