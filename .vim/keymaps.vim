" Keymaps configuration

" Leader key
let mapleader = " "
set timeoutlen=500

" Disable ex mode
nnoremap q: <Nop>

" FZF
imap <C-f> <Plug>(fzf-complete-line)
nmap <C-f> :Lines<return>

" Non-buffer overwrite keybinds (delete to black hole register)
nnoremap <leader>d "_d
vnoremap <leader>d "_d
nnoremap <leader>D "_D
vnoremap <leader>D "_D
nnoremap <leader>c "_c
vnoremap <leader>c "_c
nnoremap <leader>C "_C
vnoremap <leader>C "_C
nnoremap <leader>x "_x
vnoremap <leader>x "_x
nnoremap <leader>X "_X
vnoremap <leader>X "_X

" Show documentation
nnoremap <silent> K :call <SID>show_documentation()<CR>

" NERD Commenter
nmap <Leader>t <Plug>NERDCommenterToggle
xmap <Leader>t <Plug>NERDCommenterToggle
nmap <Leader>ta <Plug>NERDCommenterAltDelimsToggle
xmap <Leader>ta <Plug>NERDCommenterAltDelimsToggle

" NERDTree
nnoremap <Leader>n :NERDTreeToggle<CR>
xnoremap <Leader>n :NERDTreeToggle<CR>

" Git gutter
nmap <Leader>hn <Plug>(GitGutterNextHunk)
map ghn <Plug>(GitGutterNextHunk)
nmap <Leader>hN <Plug>(GitGutterPrevHunk)
nmap ghN <Plug>(GitGutterPrevHunk)
nmap <Leader>HN <Plug>(GitGutterPrevHunk)
nmap <Leader>hs <Plug>(GitGutterStageHunk)
nmap <Leader>hr <Plug>(GitGutterRevertHunk)

" Insert mode escape alternatives
inoremap jc <Esc>
inoremap jf <Esc>:w<return>:<Backspace>
inoremap jj <Esc>:w<return>:<Backspace>
inoremap kk <Esc>:w<return>:<Backspace>
inoremap jk <Esc>:w<return>:<Backspace>
inoremap <C-c> <Esc>:w<return>

" Terminal mode
tnoremap jf <Esc> <C-\><C-n><cmd>lua IronFocusToggle()<CR>

" Commands
command W w
command PWF echo @%
command S source ~/.config/nvim/init.vim

" Clipboard (macOS)
xmap <Leader>y :w !pbcopy<CR><CR>
nmap <Leader>y :w !pbcopy<CR><CR>
nmap <Leader>yy :%w !pbcopy<CR><CR>

" Telescope
nnoremap <leader>ff <cmd>lua require('telescope.builtin').find_files()<cr>
nnoremap <leader>fj <cmd>lua require ('telescope.builtin').git_files()<cr>
nnoremap <leader>fg <cmd>lua require('telescope.builtin').live_grep()<cr>
nnoremap <leader>fb <cmd>lua require('telescope.builtin').buffers()<cr>
nnoremap <leader>fh <cmd>lua require('telescope.builtin').help_tags()<cr>
nnoremap <leader>fz :Telescope zoxide list<cr>

" Switch to alternate buffer
nnoremap <C-e> <C-^>

" Coc completion
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Coc snippets
imap <C-o> <Plug>(coc-snippets-expand)

" Coc navigation
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Coc diagnostics
nmap gn <Plug>(coc-diagnostic-next)
nmap gN <Plug>(coc-diagnostic-prev)
nmap ge <Plug>(coc-diagnostic-next-error)
nmap gE <Plug>(coc-diagnostic-prev-error)
nmap gf <Plug>(coc-fix-current)

" Coc actions
nmap <Leader>rn <Plug>(coc-rename)
nmap <Leader>rf <Plug>(coc-refactor)
xmap <Leader>f  <Plug>(coc-format-selected)
nmap <Leader>f  <Plug>(coc-format-selected)

" Visual line
nmap <Leader>v V

" Folding
nmap <Leader>f za
vnoremap <Leader>z zf

" Insert newline without going into insert mode
nnoremap <Leader>o o<Esc>k
nnoremap <Leader>O O<Esc>j

" Bracket jumping
nmap <Leader>w %
vmap <Leader>w %

" Line moving
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
inoremap <A-j> <Esc>:m .+1<CR>==gi
inoremap <A-k> <Esc>:m .-2<CR>==gi
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" LaTeX
nmap <leader>bb :w<cr> :!pdflatex %:r.tex && bibtex %:r.aux && pdflatex %:r.tex && pdflatex %:r.tex && rm %:r.aux %:r.log %:r.blg %:r.bbl<cr>
nmap <leader>bv :!zathura %:r.pdf > /dev/null 2>&1 &<cr><cr>

" Twilight mode
nnoremap <leader>z :Twilight<CR>
