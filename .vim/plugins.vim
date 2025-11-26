" Editing
Plug 'preservim/nerdcommenter'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug '/usr/local/opt/fzf'
Plug 'junegunn/fzf.vim'
Plug 'junegunn/fzf'
Plug 'nanotee/zoxide.vim'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'tpope/vim-surround'
Plug 'easymotion/vim-easymotion'
Plug 'github/copilot.vim' 
"<------------- note: right now there is a weird bug
"that makes you need to comment it out to use it
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'jvgrootveld/telescope-zoxide'
Plug 'nvim-lua/popup.nvim'
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'jbyuki/instant.nvim'
Plug 'rodrigore/coc-tailwind-intellisense', {'do': 'yarn install --frozen-lockfile && yarn run build'}
Plug 'iamcco/coc-tailwindcss',  {'do': 'yarn install --frozen-lockfile && yarn run build'}
Plug 'hkupty/iron.nvim'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/vim-emoji'
Plug 'dhruvasagar/vim-table-mode'

""Notifications
Plug 'rcarriga/nvim-notify'

""VimTex
Plug 'lervag/vimtex'

""UltiSnips
Plug 'sirver/ultisnips'
Plug 'KeitaNakamura/tex-conceal.vim'

""Obsidian
Plug 'epwalsh/obsidian.nvim'

"Commenting for tsx
Plug 'JoosepAlviste/nvim-ts-context-commentstring'
Plug 'numToStr/Comment.nvim'

"" Yay, pass source=true if you want to build from source
""Plug 'yetone/avante.nvim', { 'branch': 'main', 'do': 'make' }
""Plug 'yetone/avante.nvim', { 'branch': 'main', 'source': 'true', 'do': { -> avante#build() }, 'on': 'AvanteAsk' }
"Plug 'yetone/avante.nvim', { 'branch': 'main', 'do': { -> avante#build('source=true') }}
""autocmd! User avante.nvim lua require('avante_lib').load()
"


" Deps
Plug 'stevearc/dressing.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'MunifTanjim/nui.nvim'

" Optional deps
Plug 'nvim-tree/nvim-web-devicons' "or Plug 'echasnovski/mini.icons'
Plug 'HakonHarnes/img-clip.nvim'

" Yay, pass source=true if you want to build from source
Plug 'yetone/avante.nvim', { 'branch': 'main', 'do': { -> avante#build('source=true') } }
Plug 'MeanderingProgrammer/render-markdown.nvim'

"Decent
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'wadackel/vim-dogrun'
"Favorite so far:
Plug 'shapeoflambda/dark-purple.vim' " rec
Plug 'arzg/vim-colors-xcode'
Plug 'sonph/onehalf', {'rtp': 'vim/'}
Plug 'ayu-theme/ayu-vim'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'morhetz/gruvbox'
Plug 'lifepillar/vim-gruvbox8'
Plug 'sainnhe/gruvbox-material'
Plug 'catppuccin/vim', { 'as': 'catppuccin' }

"   HUD
Plug 'luochen1990/rainbow'
Plug 'airblade/vim-gitgutter'
Plug 'rickhowe/diffchar.vim'
Plug 'Yggdroot/indentLine'

"   tmux integration
Plug 'christoomey/vim-tmux-navigator'
Plug 'nathom/tmux.nvim'

"- HUD Toggles
Plug 'preservim/nerdtree'

" Rendering
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app & yarn install' }
Plug 'chrisbra/Colorizer'
Plug 'jaxbot/semantic-highlight.vim'
Plug 'folke/zen-mode.nvim'
Plug 'folke/twilight.nvim'
Plug 'metakirby5/codi.vim'
Plug 'junegunn/goyo.vim'


Plug 'folke/lazy.nvim'