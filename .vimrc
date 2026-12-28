" Standalone Vim fallback. No plugin manager or external tools required.
set nocompatible
let mapleader = " "
filetype plugin indent on
syntax enable

set number relativenumber cursorline scrolloff=8 wrap linebreak
set expandtab tabstop=4 shiftwidth=4 softtabstop=4 autoindent
set ignorecase smartcase incsearch nohlsearch
set hidden autoread splitbelow splitright wildmenu mouse=a
set timeoutlen=350 ttimeoutlen=50
if has('clipboard')
  set clipboard=unnamed
endif
if has('persistent_undo')
  let &undodir = expand('~/.vim/undo') . '//'
  if !isdirectory(&undodir)
    silent! call mkdir(&undodir, 'p', 0700)
  endif
  if isdirectory(&undodir)
    set undofile
  endif
endif

" Tenebris accents over the terminal background.
set background=dark
if has('termguicolors') && ($COLORTERM =~ 'truecolor\|24bit' || $TERM =~ 'ghostty\|tmux')
  set termguicolors
endif
hi Normal       ctermfg=252 ctermbg=NONE guifg=#c8c8c8 guibg=NONE
hi Comment      ctermfg=244 guifg=#808080
hi Constant     ctermfg=139 guifg=#ae98b8
hi Identifier   ctermfg=252 guifg=#c8c8c8
hi Statement    ctermfg=253 guifg=#d8d8d8
hi PreProc      ctermfg=139 guifg=#ae98b8
hi Type         ctermfg=110 guifg=#91a7d8
hi Special      ctermfg=180 guifg=#d5ae87
hi LineNr       ctermfg=240 guifg=#606060
hi CursorLineNr ctermfg=139 guifg=#ae98b8
hi CursorLine   cterm=NONE ctermbg=234 gui=NONE guibg=#181818
hi Visual       ctermbg=238 guibg=#38313b
hi Search       ctermfg=16 ctermbg=139 guifg=#0c0c0c guibg=#ae98b8

inoremap jk <Esc>
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <leader>sl :vsplit<Space>
nnoremap <leader>sj :split<Space>
nnoremap <leader>e :Explore<CR>
nnoremap H :bprevious<CR>
nnoremap L :bnext<CR>
nnoremap <leader>bd :bdelete<CR>
xnoremap J :move '>+1<CR>gv=gv
xnoremap K :move '<-2<CR>gv=gv
xnoremap <leader>p "_dP
