runtime ftplugin/man.vim
packadd comment
syntax on
filetype plugin indent on

set number
set laststatus=2
set statusline=%F%m%=%3p%%\ %l:%c
set guifont=JetBrains\ Mono:h16
set fillchars+=vert:▏
set visualbell

" Search
set incsearch
set hlsearch
set ignorecase
set smartcase

" Indentation
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

colorscheme thegoodluck

" Leader & Mappings
let mapleader = "\<Space>"
nnoremap <Space> <Nop>

nnoremap <leader><Left> :tabprevious<CR>
nnoremap <leader><Right> :tabnext<CR>
nnoremap <leader>mo :e ~/dev/mondq<CR>:cd ~/dev/mondq<CR>
nnoremap <leader>mb :e ~/dev/mondq/backend<CR>:cd ~/dev/mondq/backend<CR>
nnoremap <leader>ts :botright terminal ++rows=12<CR>
nnoremap <leader>tt :tab terminal<CR>
nnoremap <leader>ce :e ~/.vimrc<CR>
nnoremap <leader>cr :so ~/.vimrc<CR>
nnoremap <leader>cd :colorscheme gruberdarker<CR>
nnoremap <leader>cl :colorscheme thegoodluck<CR>
nnoremap <leader>nn :windo set nonumber norelativenumber<CR>
nnoremap <leader>nu :windo set number norelativenumber<CR>
nnoremap <leader>nr :windo set relativenumber<CR>
nnoremap <silent> <leader>h :let @/='\<'.expand('<cword>').'\>'<CR>:set hlsearch<CR>
nnoremap <leader>ch :noh<CR>
nnoremap <leader>qo :copen<CR>
nnoremap <leader>qc :cclose<CR>
nnoremap <leader>/ /\<<C-r><C-w>\>

" Mouse & Clipboard
if !has('gui_running') && !has('nvim')
    set ttymouse=sgr
endif
set mouse=a
set clipboard=unnamed

" Netrw
let g:netrw_mousemaps = 0
" let g:netrw_keepdir = 0
let g:netrw_liststyle = 1

augroup NetrwMouseFix
  autocmd!
  autocmd GUIEnter * set mouse=a
  autocmd FileType netrw setlocal nowinfixwidth nowinfixheight
  autocmd FileType netrw nnoremap <buffer> <2-LeftMouse> <CR>
  autocmd FileType netrw xnoremap <buffer> <2-LeftMouse> <Esc><CR>
augroup END

" Filetype Settings
augroup my_filetypes
  autocmd!
  autocmd FileType go setlocal noexpandtab
  autocmd FileType go nnoremap <buffer> <leader>gi :GoImplements<CR>
  autocmd FileType go nnoremap <buffer> gr :GoReferrers<CR>
augroup END

" macOS & MacVim
if has('macunix')
  let $PATH = $PATH . ':/usr/bin:/bin:/usr/sbin:/sbin'
endif

if has('gui_macvim')
  nnoremap <D-1> 1gt
  nnoremap <D-2> 2gt
  nnoremap <D-3> 3gt
  nnoremap <D-4> 4gt
  nnoremap <D-5> 5gt
  nnoremap <D-6> 6gt
  nnoremap <D-7> 7gt
  nnoremap <D-8> 8gt
  nnoremap <D-9> 9gt
  nnoremap <D-0> :tablast<CR>
endif

" File Finding & Grep
set path=.,**
set wildignore+=*/.git/*,*/vendor/*,*/node_modules/*
set wildmenu
set wildmode=longest:full,full

if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case
  set grepformat=%f:%l:%c:%m
endif

" Run shell command in a scratch split without leading blank line
command! -nargs=+ -complete=shellcmd R new | setlocal buftype=nofile bufhidden=wipe noswapfile | r !<args> 

" Fix for netrw double click
augroup NetrwMouseFix
  autocmd!
  autocmd GUIEnter * set mouse=a
  autocmd FileType netrw setlocal nowinfixwidth nowinfixheight
  autocmd FileType netrw nmap <buffer> <2-LeftMouse> <CR>
  autocmd FileType netrw xmap <buffer> <2-LeftMouse> <Esc><CR>
augroup END

if filereadable(expand("~/.vimrc.local"))
  source ~/.vimrc.local
endif


