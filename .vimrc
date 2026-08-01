"""""""""""""""""""""""""""""""""""""""""""""""""""
" INITIAL SETUP                                   "
"""""""""""""""""""""""""""""""""""""""""""""""""""

set nocompatible
filetype off
set encoding=utf8

set keymap=bulgarian-bds
set iminsert=0
set imsearch=-1

"""""""""""""""""""""""""""""""""""""""""""""""""""
" CALL PLUGINS                                    "
"""""""""""""""""""""""""""""""""""""""""""""""""""

set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

" use the Vundle plugin manager
Plugin 'VundleVim/Vundle.vim' 

" LaTeX compilation in vim
Plugin 'lervag/vimtex' 
" vim snippets
Plugin 'SirVer/ultisnips' 

" OPTIONAL PLUGINS
" undo tree
Plugin 'mbbill/undotree' 

" surround words easily
Plugin 'tpope/vim-surround' 

" comment and uncomment things out
Plugin 'tpope/vim-commentary' 

" additional search options
Plugin 'tpope/vim-abolish' 

" gruvbox colorscheme
Plugin 'morhetz/gruvbox' 

call vundle#end() 

filetype plugin indent on   
syntax enable

"""""""""""""""""""""""""""""""""""""""""""""""""""
" VIMTEX AND SNIPPET SETTINGS                     "
"""""""""""""""""""""""""""""""""""""""""""""""""""

let maplocalleader = ","

" use zathura as pdf viewer
let g:vimtex_view_method = 'zathura'

" shortcut for forward search in pdf viewer
nmap <localleader>v <plug>(vimtex-view)

" let g:vimtex_imaps_enabled = 0

" disable quickfix
" let g:vimtex_quickfix_enabled = 0

" ignore quickfix messages
let g:vimtex_quickfix_ignore_filters = [
      \ 'Underfull \\hbox',
      \ 'Overfull \\hbox',
      \ 'LaTeX Warning: .\+ float specifier changed to',
      \ 'LaTeX hooks Warning',
      \ 'Package siunitx Warning: Detected the "physics" package:',
      \ 'Package hyperref Warning: Token not allowed in a PDF string',
      \]

" configure snippet triggers
let g:UltiSnipsExpandTrigger="<Tab>"
let g:UltiSnipsJumpForwardTrigger="<Tab>"
let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
let g:UltiSnipsEditSplit="vertical"
let g:UltiSnipsSnippetDirectories=[$HOME.'/.vim/UltiSnips']  

" refresh snippets
nnoremap <localleader>q <Cmd>call UltiSnips#RefreshSnippets()<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""
" OTHER PLUGIN SETTINGS                           "
"""""""""""""""""""""""""""""""""""""""""""""""""""

nnoremap <F5> :UndotreeToggle<CR>
let g:undotree_DiffAutoOpen = 0
if has("persistent_undo")
	set undodir=$HOME/.undodir
	set undofile
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""
" PLAIN VIM SETTINGS                              "
"""""""""""""""""""""""""""""""""""""""""""""""""""

" Bulgarian keymap
set keymap=bulgarian-bds
set iminsert=0
set imsearch=0
" use British English and Bulgarian for spell checking
set dictionary=en_gb
set spelllang=en_gb,bg 

" character counter
set ruler 
" line numbers
set nu 

" highlight all searches (disable with <C-l> as per remapping)
set hls 
" highlight first match
set incsearch 
" be smart about case sensitivity
set smartcase
" make :grep call ack instead (install ack first!)
set grepprg=ack\ --nogroup\ --column\ $* 
set grepformat=%f:%l:%c:%m

" enable autocompletion
set wildmenu 
" zsh-like autocomplete
set wildmode=full 

" 100 ms escape delay
set ttimeoutlen=100 

" adjust <C-a> <C-x> recognition
set nrformats= 

" mouse can resize windows
set mouse=a 

" allow switching buffers without bang
set hidden 

" return to last edit position when opening files
autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" delete trailing white space on save
fun! CleanExtraSpaces()
    let save_cursor = getpos(".")
    let old_query = getreg('/')
    silent! %s/\s\+$//e
    call setpos('.', save_cursor)
    call setreg('/', old_query)
endfun

"""""""""""""""""""""""""""""""""""""""""""""""""""
" REMAPPINGS                                      "
"""""""""""""""""""""""""""""""""""""""""""""""""""

" save outside ex mode
nmap <leader>w :w!<CR>

" edit .vimrc
nmap <leader>v :tabedit $MYVIMRC<CR>

" create new line and go back up
nnoremap <C-s> o<Esc>k

" easy window navigation
map <C-j> <C-W>j
map <C-k> <C-W>k
map <C-h> <C-W>h
map <C-l> <C-W>l

" cycle through buffers
map <leader>l :bnext<cr>
map <leader>h :bprevious<cr>

" remap noh to <C-q> (clear and redraw screen)
nnoremap <C-q> :<C-u>nohlsearch<CR><C-l>

" make * search for visual selection
xnoremap * :<C-u>call <SID>VSetSearch('/')<CR>/<C-R>=@/<CR><CR>
xnoremap # :<C-u>call <SID>VSetSearch('?')<CR>?<C-R>=@/<CR><CR>
function! s:VSetSearch(cmdtype)
  let temp = @s
  norm! gv"sy
  let @/ = '\V' . substitute(escape(@s, a:cmdtype.'\'), '\n', '\\n', 'g')
  let @s = temp
endfunction

" toggle spell check
nmap <leader>ss :setlocal spell!<CR>

" make switching between keymaps easier
inoremap <C-c> <C-^> 

"""""""""""""""""""""""""""""""""""""""""""""""""""
" APPLY GRUVBOX COLORSCHEME                       "
"""""""""""""""""""""""""""""""""""""""""""""""""""

" preserve spelling highlights
let g:gruvbox_guisp_fallback = "bg"
" fancy colours
set termguicolors
autocmd vimenter * ++nested colorscheme gruvbox
set background=dark 

"""""""""""""""""""""""""""""""""""""""""""""""""""
" SOURCE .vimrc AUTOMATICALLY                     "
"""""""""""""""""""""""""""""""""""""""""""""""""""

if has("autocmd")
	autocmd bufwritepost .vimrc source $MYVIMRC
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""
" CALL SERVER (PUT AT THE BOTTOM)                 "
"""""""""""""""""""""""""""""""""""""""""""""""""""

" enable inverse search (^Click in zathura)
if empty(v:servername) && exists('*remote_startserver')
  call remote_startserver('VIM')
endif
