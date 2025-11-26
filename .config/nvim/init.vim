" Neovim Configuration Entry Point

" Load Vim runtime and shared config
set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath=&runtimepath
source ~/.vimrc

" Load Neovim-only Lua config
lua require('init')
