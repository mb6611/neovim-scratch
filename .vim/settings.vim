" Vim settings and plugin configuration

" Basic settings
set nocompatible
exe 'set rtp+=' . $VIMCONFIG
set rtp+=/usr/local/opt/fzf

" Backup settings
set nobackup
set nowritebackup

" Performance
set ttyfast
set lazyredraw
set updatetime=100

" Scrolling and display
set scrolloff=5
set matchpairs+=<:>

" Auto-reload
set autoread

" Line numbers
set number
set ruler
set showmatch
set nu rnu

" Encoding
set encoding=utf-8

" Invisibles
set nolist

" Search
set hlsearch
set incsearch
set ignorecase
set smartcase

" Indentation
set shiftwidth=4
set smartindent
set expandtab

" Line wrapping
set textwidth=0
set wrapmargin=0

" Folding
set foldmethod=manual
set foldlevelstart=5
set nofoldenable

" Mouse
set mouse=a

" UI
set cmdheight=1
set signcolumn=yes
set statusline=　
set noshowmode
set noshowcmd
set shortmess+=F
set laststatus=0
set fillchars=fold:\ ,vert:\│,eob:\ ,msgsep:‾

" Splits
set splitbelow
set splitright

" Filetype
filetype plugin indent on

" Conceal
set conceallevel=0

" Completion
set completefunc=emoji#complete

" Plugin configuration

" Coc
let g:coc_node_path = trim(system('which node'))
let g:coc_snippet_next = 'jn'
let g:coc_snippet_prev = 'jh'

" IndentLine
let g:indentLine_char = '▏'
let g:indentLine_conceallevel = 1
let g:indentLine_concealcursor = 'nv'

" Rainbow parentheses
let g:rainbow_active = 1
let g:rainbow_conf = {
\	'guifgs': ['magenta', 'cyan', 'orange', 'green', 'yellow'],
\}

" Git gutter
let g:gitgutter_highlight_linenrs = 0
let g:gitgutter_sign_added = '+'
let g:gitgutter_sign_modified = '~'
let g:gitgutter_sign_removed = '-'

" Codi
let g:codi#interpreters = {
\	'python': {
\		'bin': 'python3',
\		'prompt': '^\(>>>\|\.\.\.\) ',
\	},
\}

" NERD Commenter
let g:NERDDefaultAlign = 'left'

" Copilot
let g:copilot_filetypes = {'markdown': v:true, 'yaml': v:true}

" Instant.nvim
let g:instant_username = "matt"

" VimTeX
let g:vimtex_view_method = 'zathura'
let g:vimtex_view_general_viewer = 'okular'
let g:vimtex_view_general_options = '--unique file:@pdf\#src:@line@tex'
let g:vimtex_compiler_method = 'latexmk'
let g:vimtex_quickfix_open_on_warning = 0
let g:vimtex_quickfix_mode = 0
let g:vimtex_quickfix_disable_warning_message = 1
let g:vimtex_syntax_conceal_disable = 1

" UltiSnips
let g:UltiSnipsExpandTrigger = 'vv'
let g:UltiSnipsJumpForwardTrigger = '<tab>'
let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'

" Markdown preview
let g:mkdp_auto_start = 0
let g:mkdp_auto_close = 1
let g:mkdp_refresh_slow = 0
let g:mkdp_command_for_global = 0
let g:mkdp_open_to_the_world = 0
let g:mkdp_open_ip = ''
let g:mkdp_browser = ''
let g:mkdp_echo_preview_url = 0
let g:mkdp_browserfunc = ''
let g:mkdp_preview_options = {
\	'mkit': {},
\	'katex': {},
\	'uml': {},
\	'maid': {},
\	'disable_sync_scroll': 0,
\	'sync_scroll_type': 'middle',
\	'hide_yaml_meta': 1,
\	'sequence_diagrams': {},
\	'flowchart_diagrams': {},
\	'content_editable': v:false,
\	'disable_filename': 0,
\	'toc': {}
\}
let g:mkdp_markdown_css = ''
let g:mkdp_highlight_css = ''
let g:mkdp_port = ''
let g:mkdp_page_title = '「${name}」'
let g:mkdp_filetypes = ['markdown']
let g:mkdp_theme = 'dark'
let g:mkdp_combine_preview = 0
let g:mkdp_combine_preview_auto_refresh = 1
let g:markdown_fenced_languages = ['html', 'python', 'lua', 'vim', 'typescript', 'javascript', 'c', 'asm', 'perl', 'tex']
