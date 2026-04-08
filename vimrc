set nocompatible

" Add this config dir to runtimepath and packpath
set runtimepath^=~/.config/vim
set packpath^=~/.config/vim

" Use terminal colors (no termguicolors)
set notermguicolors
syntax enable

" Sync theme on startup
call theme#sync()

" Watch for changes via timer
call theme#watch()

" Also sync on focus (backup for timer)
augroup ThemeSync
  autocmd!
  autocmd FocusGained * call theme#sync()
augroup END

set number                          " Show line numbers
set relativenumber                  " Relative line numbers for jumps
set nostartofline                   " Keep cursor column when moving between lines
set scrolloff=3                     " Keep cursor away from top/bottom edge
set showmatch                       " Highlight matching brackets

" --- Search ---
set hlsearch                        " Highlight search results
set incsearch                       " Show matches while typing
set ignorecase                      " Case-insensitive search
set smartcase                       " But case-sensitive if uppercase used

" --- Indentation & Whitespace ---
set autoindent                      " Preserve indentation
set expandtab                       " Use spaces instead of tabs
set tabstop=4 shiftwidth=4          " 4-space indentation
set backspace=indent,eol,start      " Sensible backspace behavior

" --- Editing ---
set mouse=a                         " Enable mouse in all modes
set undofile                        " Persistent undo across sessions
set wildmode=longest,list,full      " Better command-line completion

" --- Clear search highlight on Enter ---
nnoremap <CR> :noh<CR>

set hidden                      " Allow unsaved buffers in background
set splitbelow splitright       " More intuitive split directions
set breakindent                 " Preserve indent on wrapped lines
set signcolumn=auto             " Show sign column only when needed
set virtualedit=block           " Block selection can extend past EOL

set listchars=tab:→\ ,trail:·   " Show whitespace chars (already needed set list)
set list
set colorcolumn=120              " Visual guide at 80 chars

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
" Center view after search jumps (pairs well with your hlsearch)
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Make Y consistent with D and C
nnoremap Y y$

" Keep visual selection when indenting
xnoremap < <gv
xnoremap > >gv

set autoread                " Auto-reload files changed outside vim
set confirm                 " Ask instead of failing on unsaved changes
set formatoptions+=j        " Remove comment leader when joining lines
set ttimeoutlen=10          " Near-instant <Esc> response

" Paste without clobbering the yank register in visual mode
xnoremap p pgvy

set path+=**                " :find searches subdirs recursively
set wildmenu                " Visual menu for tab-completion (pairs with your wildmode)
" Use ripgrep if available
if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case
  set grepformat=%f:%l:%c:%m
endif

" Toggle spell check
nnoremap <leader>s :setlocal spell! spelllang=en_us<CR>

" Trim trailing whitespace
function! TrimWhitespace()
  let l:save = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:save)
endfunction
command! TrimWS call TrimWhitespace()


set completeopt=menu,menuone,noselect  " Better completion popup behavior
set pumheight=10                        " Limit popup height

nnoremap <Space>b :call finder#buffers()<CR>
nnoremap <Space>f :call finder#files()<CR>
