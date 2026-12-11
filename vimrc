syntax on
set mouse=a
set number
set laststatus=2
set statusline=
set statusline+=%F%m
set statusline+=%=
set statusline+=%3p%%
set statusline+=\ %l:%c
set guifont=JetBrains\ Mono:h16
set is hls

let g:netrw_liststyle = 1
let mapleader="\<Space>"

nnoremap <leader><Left> :tabprevious<CR>
nnoremap <leader><Right> :tabnext<CR>
nnoremap <leader>mo :e ~/dev/mondq<CR>
nnoremap <leader>t :botright terminal ++rows=12<CR>
nnoremap <leader>ce :e ~/.vimrc<CR>
nnoremap <leader>cr :so ~/.vimrc<CR>
nnoremap <leader>nn :windo set nonumber<CR>
nnoremap <leader>nu :windo set number<CR>

