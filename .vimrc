" Portable .vimrc shared between Vim and Neovim
" Refactored from monolithic configuration to modular architecture

" Set up vim-plug plugin manager
call plug#begin('~/.vim/plugged')
source ~/.vim/plugins.vim
call plug#end()

" Load shared configuration files
source ~/.vim/settings.vim
source ~/.vim/keymaps.vim
source ~/.vim/autocmds.vim
source ~/.vim/functions.vim
source ~/.vim/colors.vim
