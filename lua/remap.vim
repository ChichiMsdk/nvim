let mapleader = " "

nnoremap <silent><C-s> :Telescope grep_string<CR>
nnoremap <silent><C-2> :echo "Pressed Ctrl-2"<CR>

function! Command_Line_Cd(cwd = getcwd())
  let result = input("Go to directory: ", a:cwd . "\\", "dir")
  if result != ""
    silent execute ':lcd ' .result
  endif
endfunction

function! Command_Line_Edit(cwd = getcwd())
  let result = input("Find file: ", a:cwd . "\\", "file")
  if result == ""
    return
  endif
  if isdirectory(result)
    silent execute ':Telescope find_files cwd=' .result 
  else 
    silent execute ':edit ' .result
  endif
endfunction

noremap <silent><C-[> :call Command_Line_Edit()<CR>
nnoremap <silent><C-m> :call Command_Line_Cd()<CR>

noremap <silent><ENTER> <ENTER>
noremap <silent><ESC> <ESC>

" Terminal
" nnoremap <silent><leader>t <cmd>lua _Wincmd1x_toggle()<CR>
nnoremap <silent><leader>t <cmd>ToggleTerm size=120 direction=vertical<CR>
" nnoremap <silent><leader>ti <cmd>lua _Wincmd2x_toggle()<CR>
tnoremap <Esc> <C-\><C-n>
nnoremap <silent><ESC> :noh<CR>

nnoremap <silent>gf gF

" Firefox open msdn
nmap <F1> :silent !firefox.exe "https://www.google.com/search?q=<cword>&btnI"<CR>

" Functions in base\commander\main.lua
" nnoremap <silent><leader>cm :lua show_file_lines(vim.g.makeFile)<CR>
" nnoremap <silent><leader>cc :lua show_file_lines(vim.g.cmdFile)<CR>

" Functions in base\remap.lua
nnoremap <silent><C-/> :lua SendCommandToggleTerm()<CR>

" Undotree
nnoremap <silent><leader>0 :UndotreeToggle<CR>:UndotreeFocus<CR>

" Telescope
nnoremap <silent><C-f> :Telescope find_files<CR>
nnoremap <silent><C-b> :Telescope buffers<CR>
nnoremap <silent><leader>l :lua require("telescope").extensions.live_grep_args.live_grep_args()<CR>

function! My_Telescope(picker = "find_files", cwd = getcwd())
  silent execute ':Telescope ' .a:picker .' cwd=' .a:cwd
endfunction

command! -nargs=? -complete=environment -complete=dir TF silent :call My_Telescope("find_files", <q-args>)
command! -nargs=? -complete=environment -complete=dir TS silent :call My_Telescope("grep_string", <q-args>)
command! -nargs=? -complete=environment -complete=dir TT silent :call My_Telescope("tags", <q-args>)
command! -nargs=? -complete=environment -complete=dir TJ silent :call My_Telescope("jumplist", <q-args>)

" Oil / FileExplorer
nnoremap <silent><leader>vo :Oil<CR>
nnoremap <silent><leader>vv :Oil --float <CR>
nnoremap <silent><leader>vc :Oil . --float <CR>

" Comment line
nnoremap <silent><leader>/ :TComment<CR>
vnoremap <silent><leader>/ :TCommentBlock<CR>

" Registers
nnoremap <silent><leader>cl :Telescope registers<CR>
" nnoremap <silent><leader>z :<C-u>registers<CR>:normal! "p<Left>

"paste
nnoremap <silent><C-v> "+p
vnoremap <silent><C-v> "+p
cnoremap <C-v> <C-r>+
" cnoremap <silent><C-v> <C-v>
inoremap <silent><C-v> <C-r>+

"copy to os
nnoremap <silent><C-c> "+yy
vnoremap <silent><C-c> "+y
" nnoremap <silent>yy "+yy
" vnoremap <silent>y "+y

" Delete to blackhole buffer
" nnoremap <S-del> "_dd
" vnoremap <S-del> "_d

" Move between windows
nnoremap <silent><C-k> :wincmd k<CR>
nnoremap <silent><C-j> :wincmd j<CR>
nnoremap <silent><C-h> :wincmd h<CR>
nnoremap <silent><C-l> :wincmd l<CR>

" Resize
nnoremap <C-S-Up> :resize +1<CR>
nnoremap <C-S-Down> :resize -1<CR>
nnoremap <C-S-Right> :vertical resize +1<CR>
nnoremap <C-S-Left> :vertical resize -1<CR>
nnoremap <leader>= :vertical resize +25<CR>

" Split windows
nnoremap <silent><leader>vs :vs<CR>
nnoremap <silent><leader>vh :sp<CR>

nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
vnoremap <C-d> <C-d>zz
vnoremap <C-u> <C-u>zz

" Next/Previous qflist
nnoremap <silent>]c :Copen<CR>
nnoremap <silent>[c :cw<CR>

nnoremap <silent>]a :cnext<CR>
nnoremap <silent>[a :cprevious<CR>

" Navigate tab
nnoremap gy gt
nnoremap gY gT

" Save / Quit
nnoremap <silent><leader>w :w<CR>

" Completion convenience
inoremap <C-]> <C-X><C-]>
inoremap <C-F> <C-X><C-F>
" inoremap <C-D> <C-X><C-D>
inoremap <C-L> <C-X><C-L>
