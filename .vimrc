" Specify a directory for plugins
" - Avoid using standard Vim directory names like 'plugin'
"
"call plug#end()

"set number
"set nowrap


" Set 'nocompatible' to ward off unexpected things that your distro might
" have made, as well as sanely reset options when re-sourcing .vimrc
set nocompatible

" Enhanced completion in command-line mode
set wildmenu


" map alt_gr_r to CTRL_r
nnoremap ® <C-r>
inoremap ® <C-r>

" map alt_gr_b to CTRL_b
nnoremap “ <C-b>
inoremap “ <C-b>

" map alt_gr_f to CTRL_f
nnoremap đ <C-f>
inoremap đ <C-f>

" map AI_v to CTRL_v
"nnoremap [O  <C-v>
"inoremap [O  <C-v>

" map alt_gr_v to CTRL_v
nnoremap „ <C-v>
inoremap „ <C-v>

" map alt_gr_d to CTRL_d
nnoremap ð <C-d>
inoremap ð <C-d>

" map alt_gr_t to CTRL_t
nnoremap þ <C-t>
inoremap þ <C-t>

" map alt_gr_d to CTRL_d
nnoremap ª <C-a>
inoremap ª <C-a>

"set wildoptions=pum


" < → shift left (the usual behavior).
" gv → reselect the last visual selection.
" (pressing < twice) will shift left twice instead of once and then losing selection.
" visual shifting (builtin-repeat)
" visual shifting (builtin-repeat)
vnoremap < <gv
vnoremap > >gv

set fileformat=unix
set encoding=UTF-8

"set viminfofile=NONE
set viminfo=%,<800,'10,/50,:1000,h,f0,n~/.vim/cache/.viminfo
"           | |    |   |   |    | |  + viminfo file path
"           | |    |   |   |    | + file marks 0-9,A-Z 0=NOT stored
"           | |    |   |   |    + disable 'hlsearch' loading viminfo
"           | |    |   |   + command-line history saved
"           | |    |   + search history saved
"           | |    + files marks saved
"           | + lines saved each register (old name for <, vi6.2)
"           + save/restore buffer list

" Attempt to determine the type of a file based on its name and possibly its
" contents. Use this to allow intelligent auto-indenting for each filetype,
" and for plugins that are filetype specific.
filetype plugin on

" Enable syntax highlighting
syntax on

" Vim with default settings does not allow easy switching between multiple files
" in the same editor window. Users can use multiple split windows or multiple
" tab pages to edit multiple files, but it is still best to enable an option to
" allow easier switching between files.
"
" One such option is the 'hidden' option, which allows you to re-use the same
" window and switch from an unsaved buffer without saving it first. Also allows
" you to keep an undo history for multiple files when re-using the same window
" in this way. Note that using persistent undo also lets you undo in multiple
" files even in the same window, but is less efficient and is actually designed
" for keeping undo history after closing Vim entirely. Vim will complain if you
" try to quit without saving, and swap files will keep you safe if your computer
" crashes.
set hidden

" Better command-line completion
set wildmenu

" Show partial commands in the last line of the screen
set showcmd

" Use case insensitive search, except when using capital letters
set ignorecase
set smartcase
set incsearch

" Allow backspacing over autoindent, line breaks and start of insert action
set backspace=indent,eol,start

" When opening a new line and no filetype-specific indenting is enabled, keep
" the same indent as the line you're currently on. Useful for READMEs, etc.
set autoindent

" Stop certain movements from always going to the first character of a line.
" While this behaviour deviates from that of Vi, it does what most users
" coming from other editors would expect.
set nostartofline

" Display the cursor position on the last line of the screen or in the status
" line of a window
set ruler

set cursorline

" Always display the status line, even if only one window is displayed
set laststatus=2

" Instead of failing a command because of unsaved changes, instead raise a
" dialogue asking if you wish to save changed files.
set confirm

" Use visual bell instead of beeping when doing something wrong
set visualbell
" And reset the terminal code for the visual bell. If visualbell is set, and
" this line is also included, vim will neither flash nor beep. If visualbell
" is unset, this does nothing.
set t_vb=

" Directories for persistent Vim data
call mkdir(expand('~/.vim/undo'), 'p', 0700)
call mkdir(expand('~/.vim/swap'), 'p', 0700)
call mkdir(expand('~/.vim/backup'), 'p', 0700)
call mkdir(expand('~/.vim/cache'), 'p', 0700)

" Persistent undo
set undofile
set undodir=~/.vim/undo//
set undolevels=10000

" Swap and backup files
set directory=~/.vim/swap//
set backupdir=~/.vim/backup//
set writebackup

"set runtimepath^=~/.vim/pack/tpope/start/surround/plugin/surround.vim
"set runtimepath^=~/.vim/pack/tpope/start/repeat/autoload/repeat.vim
set norelativenumber
set nonumber
set showmatch
set matchtime=2
set showmode
set autowrite
set wrapmargin=8
set report=1

" Highlight searches
set hlsearch
:let loaded_matchparen = 1
hi Search ctermbg=LightYellow
hi Search ctermfg=Red

set tabstop=8
set shiftwidth=3
set softtabstop=3
set expandtab
set nomagic
set exrc
"set secure
set listchars=tab:→\ ,nbsp:␣,trail:•,precedes:«,extends:»
set list


" Keep context visible when scrolling
set scrolloff=0
set sidescrolloff=5

" Natural placement of new split windows
set splitbelow
set splitright

" Command-line completion and history
set wildmode=longest:full,full
set history=1000

" Do not interpret leading zeros as octal numbers
set nrformats-=octal

" Switch between split windows
"noremap <silent> <C-Right> <c-w>l
"noremap <silent> <C-Left> <c-w>h
"noremap <silent> <C-Up> <c-w>k
"noremap <silent> <C-Down> <c-w>j

" Formatting paragraph
" nnoremap <F1> gqap
nnoremap <F1> gq}

" Formatting until next %
nnoremap <F2> gq/%

" Show all special characters and spaces etc on/off
"nnoremap <F3> :set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»
:set list
"nnoremap <F4> :set listchars=tab:→\ ,nbsp:␣,trail:•,precedes:«,extends:»
:set list

" Show all whitespace characters
nnoremap <F3> :set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»<CR>:set list<CR>

" Show selected whitespace characters
nnoremap <F4> :set listchars=tab:→\ ,nbsp:␣,trail:•,precedes:«,extends:»<CR>:set list<CR>

"Remove all trailing whitespace by pressing F5
"nnoremap <F5> ma:let _s=@/<Bar>:%s/\%ua0/ /ge<Bar>:%s/\s\+$//e<Bar>:%s/\r//e<Bar>:let @/=_s<CR>'a
function! CleanWhitespace() abort
    let l:view = winsaveview()
    let l:search = @/

    silent! %s/\m\%u00a0/ /ge
    silent! %s/\m\s\+$//e
    silent! %s/\r//ge

    let @/ = l:search
    call winrestview(l:view)
endfunction
nnoremap <silent> <F5> :call CleanWhitespace()<CR>

"Switch of search highlightning
nnoremap <silent> <F6> :nohlsearch<CR>

" Introduce a space between each character
xnoremap <F7> s<C-r>=substitute(@", '\m.\ze.', '& ', 'g')<CR>

" To remove parantheses (start with cursor on a paranthes and it will remove also the matching one)
nnoremap <F8> ma%x`ax

" Vim spell checker 
"nnoremap <F9> :setlocal spell! spelllang=en_us<CR>
nnoremap <F9> mx}o\index{}P`x

" add current word as index
nnoremap <F10> mxyiW}o\index{}P`x

"Remapping PgUp PgDw and arrow keys to work in insert mode
inoremap <PageDown> <Esc><C-f>
inoremap <PageUp>   <Esc><C-b>

" mapping escape to jj in insert mode
inoremap jj <ESC>

" Fixing typos on command line like writing :E automatically switches to :e
cabbrev E e
cabbrev G g
cabbrev T t
cabbrev B b

" Cycling through tabs
"nnoremap <C-Left> :tabprevious<CR>
"nnoremap <C-Right> :tabnext<CR>

" Cycling through buffers
nnoremap <silent> <C-Right> :bn<CR>
nnoremap <silent> <C-Left>  :bp<CR>
nnoremap <silent> <C-Up>    :ls<CR>
nnoremap <silent> <C-Down>  :bd<CR>

" Cycling through vimgreps
nnoremap <silent> <A-Right> :cnext<CR>
nnoremap <silent> <A-Left>  :cprev<CR>
nnoremap <silent> <A-Up>    :copen<CR>
nnoremap <silent> <A-Down>  :cclose<CR>

let fortran_free_source=1
let fortran_have_tabs=0
let fortran_more_precise=1
let fortran_do_enddo=1

" Function to source only if file exists
function! SourceIfExists(file)
  if filereadable(expand(a:file))
    exe 'source' a:file
  endif
endfunction
autocmd FileType plaintex,tex,latex :source ~/Dropbox/systemfiles/exrc_tex
autocmd FileType fortran  :source ~/Dropbox/systemfiles/exrc_fortran

" Source configuration file if it exists
function! SourceIfExists(file) abort
    let l:file = expand(a:file)
    if filereadable(l:file)
        execute 'source' fnameescape(l:file)
    endif
endfunction

" Filetype-specific and project-specific configuration
augroup CustomFileTypes
    autocmd!
    autocmd FileType plaintex,tex,latex
        \ call SourceIfExists('~/Dropbox/systemfiles/exrc_tex')

    autocmd FileType fortran
        \ call SourceIfExists('~/Dropbox/systemfiles/exrc_fortran')

    autocmd FileType * call SourceIfExists('.exrc')
augroup END

" Use ripgrep if available
if executable('rg')
    set grepprg=rg\ --vimgrep\ --smart-case
    set grepformat=%f:%l:%c:%m
endif

" Automatically display search and compilation results
augroup AutoQuickfix
    autocmd!
    autocmd QuickFixCmdPost grep,grepadd,vimgrep,vimgrepadd,make cwindow
    autocmd QuickFixCmdPost lgrep,lgrepadd,lvimgrep,lvimgrepadd,lmake lwindow
augroup END
