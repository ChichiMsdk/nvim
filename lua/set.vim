let s:check_build_path = g:myvimrc . '/lua/functions.vim'
let s:undodir_path = g:myvimrc . 'undofile'
execute "source " . s:check_build_path
execute "set undodir=" . s:undodir_path


autocmd DirChanged * call Source_if_exists(".chichi_session.vim", ".")
autocmd DirChanged *.c,*.cpp call Check_build_file()

filetype on
filetype plugin on
filetype indent on
syntax enable

set cmdheight=1
set pumheight=5
set laststatus=2
set signcolumn=auto

set nu
set rnu
set spr
set more
set nuw=1
set ffs=unix,dos
set ruler
set title
set hidden
set nowrap
set mouse=a
set undofile
set hlsearch
set tabstop=2
set expandtab
set incsearch
set autoindent
set scrolloff=4
set nocursorline
set shiftwidth=2
set termguicolors
set softtabstop=2
" set ssop+=options
set noequalalways
set foldlevel=100
set updatetime=4000
set colorcolumn=""
set fillchars=fold:\ 
set undolevels=1000
set foldmethod=indent
set wildoptions=tagfile
set wildignore+=*.obj,*.o,*.pdb,*.ilk,*.exe,*.lib,*.png,*.jpeg,*.jpg,*.ttf
set clipboard=unnamedplus
" set statusline=%<%f\ %h%m%r%{FugitiveStatusline()}%=%-14.(%l,%c%V%)\ %P

set shortmess+=S
" file name, modify, RO, git branch
set statusline=%n\|\ %<%f\ %h%m%r%{FugitiveStatusline()}
" column numbers
set statusline+=%=%-14.(%c%V%) 
" search count
" set statusline+=%=%{LastSearchCount()}
let &statusline ..='%{v:hlsearch ? LastSearchCount() : ""}'


"set complete+=i,d
set complete-=t
set formatoptions+=p
set formatoptions-=o
set completeopt=menuone,preview,popup

autocmd CompleteDone * pclose
autocmd FileType *c* set cino+=t0
autocmd FileType *c* set listchars=tab:<->,trail:-,space:\\u00b7

" Save current view settings on a per-window, per-buffer basis.
function! AutoSaveWinView()
    if !exists("w:SavedBufView")
        let w:SavedBufView = {}
    endif
    let w:SavedBufView[bufnr("%")] = winsaveview()
endfunction

" Restore current view settings.
function! AutoRestoreWinView()
    let buf = bufnr("%")
    if exists("w:SavedBufView") && has_key(w:SavedBufView, buf)
        let v = winsaveview()
        let atStartOfFile = v.lnum == 1 && v.col == 0
        if atStartOfFile && !&diff
            call winrestview(w:SavedBufView[buf])
        endif
        unlet w:SavedBufView[buf]
    endif
endfunction

" When switching buffers, preserve window view.
if v:version >= 700
    autocmd BufLeave * call AutoSaveWinView()
    autocmd BufEnter * call AutoRestoreWinView()
endif

" autocmd InsertLeave * set relativenumber
" autocmd InsertEnter * set norelativenumber

let &shada  ="!,'100,<50,s10,h,rA:,rB:"

let &guicursor	='n-sm:block,'
let &guicursor	.='i-c-ci-v-ve:ver15,'
let &guicursor	.='r-cr-o:hor10,'
let &guicursor	.='a:blinkwait400-blinkoff500-blinkon500-Cursor/lCursor'

" Os specific stuff
if has('win32')
  let runtimepath='~/desktop/appli/nvim-win64/share/nvim'
  let g:default_command = "longsure raddbg"

  set grepprg=rg\ --vimgrep\ -uu
  command! -nargs=+ -complete=file -bar Gr copen | silent grep! <args>

  fun! C_path()
    set tags=./tags;,tags
    set tags+=C:\devel\chihab\tags
    set tags+=C:\vc_env\useful_tags\combined_tags.txt
    " for f in glob('C:\vc_env\useful_tags\*tags', 1, 1)
    "   let &tags .= ','.f
		" endfor

    let $VC='C:\vc_env\msvc\'
    let $WINKITS='Windows\ Kits\10\Include\' . $SDK_VERSION

    set path=.,,
    let s:vulkan_sdk = 'C:\vulkan'
    let &path   .=',C:/Lib/Everything/include'
    let &path   .=',' . $MSVC_ROOT . '\include'
    let &path   .=',' . $VC . $WINKITS . '\um'
    let &path   .=',' . $VC . $WINKITS . '\shared'
    let &path   .=',' . $VC . $WINKITS . '\ucrt'
    let &path   .=',' . $VC . $WINKITS . '\winrt'
    let &path   .=',' . $VC . $WINKITS . '\cppwinrt'
    let &path   .=',' . s:vulkan_sdk . '\include'
    let &path   .=',' . s:vulkan_sdk . '\include\vulkan'

    set path+=C:\clang\lib\clang\19\include
    set path+=C:\include
    set path+=C:\devel\chihab

    set path+=C:\esp\v6.0\esp-idf\components\freertos\FreeRTOS-Kernel\include
    set path+=C:\esp\v6.0\esp-idf\components\esp_system\include
    set path+=C:\esp\v6.0\esp-idf\components\spi_flash\include
    set path+=C:\esp\v6.0\esp-idf\components\esp_hw_support\include
    set path+=C:\esp\v6.0\esp-idf\components\esp_wifi\include\esp_private
    set path+=C:\esp\v6.0\esp-idf\components\esp_wifi\include
    set path+=C:\esp\v6.0\esp-idf\components\esp_http_server\include
    set path+=C:\esp\v6.0\esp-idf\components\lwip\include\lwip
    set path+=C:\esp\v6.0\esp-idf\components\lwip\port\include
    set path+=C:\esp\v6.0\esp-idf\components\nvs_flash\include
    set path+=C:\esp\v6.0\esp-idf\components\log\include

    let s:vulkan = 'C:/vulkan/include'
    let s:vc='C:/vc_env/msvc/'
    let s:msvc_root = s:vc . 'VC/Tools/MSVC/' . $MSVC_VERSION
    let s:winkits = 'Windows\ Kits/10/Include/' . $SDK_VERSION
    let s:msvcRoot_include = s:msvc_root . '/include/*'
    let s:vc_winkits_um = s:vc . s:winkits . '/um/*'
    let s:vc_winkits_shared = s:vc . s:winkits . '/shared/*'
    let s:vc_winkits_ucrt = s:vc . s:winkits . '/ucrt/*'
    let s:vc_winkits_winrt = s:vc . s:winkits . '/winrt/*'
    let s:vc_winkits_cppwinrt = s:vc . s:winkits . '/cppwinrt/*' 
    let s:clang_19_include = 'C:/clang/lib/clang/19/include/*'

    augroup c_ronly
      au!
      execute 'autocmd BufEnter ' . 'C:/Lib/Everything/include' . ' set readonly'
      execute 'autocmd BufEnter ' . s:msvcRoot_include . ' set readonly'
      execute 'autocmd BufEnter ' . s:vc_winkits_um . ' set readonly'
      execute 'autocmd BufEnter ' . s:vc_winkits_shared . ' set readonly'
      execute 'autocmd BufEnter ' . s:vc_winkits_ucrt . ' set readonly'
      execute 'autocmd BufEnter ' . s:vc_winkits_winrt . ' set readonly'
      execute 'autocmd BufEnter ' . s:vc_winkits_cppwinrt . ' set readonly'
      execute 'autocmd BufEnter ' . s:clang_19_include . ' set readonly'
      execute 'autocmd BufEnter ' . s:vulkan . '/*' . 'set readonly'
      execute 'autocmd BufEnter ' . s:vulkan . '/vulkan/*' . ' set readonly'
      execute 'autocmd BufEnter ' . 'C:\include\*' . ' set readonly'
    augroup END
  endfun

  augroup c_path
    autocmd!
    autocmd FileType c call C_path()
    autocmd FileType cpp call C_path()
    autocmd BufEnter,BufNewFile *.c call C_path()
    autocmd BufEnter,BufNewFile *.cpp call C_path()
  augroup END

  let &shell ="cmd.exe"
endif

if &shell == "pwsh.exe"
  let &shellpipe	="2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
  let &shellredir	="-RedirectStandardOutput %s -NoNewWindow -Wait"
  let &shellquote	=""
  let &shellxquote    =""

  let &shellcmdflag   ="-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
  let &shellcmdflag   .="[Console]::InputEncoding=[Console]"
  let &shellcmdflag   .="::OutputEncoding=[System.Text.Encoding]::UTF8;"
endif
