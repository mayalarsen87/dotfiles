" ~/.vimrc

set nocompatible
filetype plugin indent on
syntax on

set number
set relativenumber
set ruler
set showcmd
set wildmenu
set lazyredraw
set showmatch
set incsearch
set hlsearch
set ignorecase
set smartcase

set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent
set smartindent

set encoding=utf-8
set backspace=indent,eol,start
set hidden
set scrolloff=4
set laststatus=2
set noshowmode

set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set undodir=~/.vim/undo//
set undofile

let mapleader=","
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader><space> :nohlsearch<CR>

" python
autocmd FileType python setlocal ts=4 sts=4 sw=4 expandtab

" markdown
autocmd FileType markdown setlocal wrap linebreak nolist textwidth=0 wrapmargin=0

colorscheme desert
