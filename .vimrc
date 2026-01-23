call plug#begin('~/.vim/plugged')
  Plug 'christoomey/vim-tmux-navigator'
call plug#end()

set nocompatible 
set conceallevel=2
syntax on 

set lazyredraw
set ttyfast
set nowrap
set ruler
set modeline
set number
set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set showcmd
set hlsearch
set laststatus=2
set noshowmode

command Reload source ~/.vimrc
command Hex %!xxd
