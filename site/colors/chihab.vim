set background=dark
" source $VIMRUNTIME/colors/vim.lua " Nvim: revert to Vim default color scheme
colorscheme gruber-darker

let g:colors_name = 'chihab'

let s:t_Co = &t_Co

hi Folded guibg=none
hi Folded guifg=#8a8980
hi Comment guifg=#8a8980
hi Todo guifg=Gray guibg=bold
hi String guifg=#57a64a
hi QuickFixLine guibg=#212121
hi Cursor guifg=Black guibg=#e4e4ef
hi Search guifg=#ffffff guibg=#373f49
hi TermCursor guifg=Black guibg=#e4e4ef
hi IncSearch guifg=#ffffff guibg=#8e772e

hi Normal guibg=#171513
hi NormalSB guibg=#171513
hi NormalNC guibg=#171513
hi NormalFloat guibg=#171513

hi Normal guibg=#282828
hi NormalSB guibg=#282828
hi NormalNC guibg=#282828
hi NormalFloat guibg=#282828

hi StatusLine guifg=#ffffff guibg=#272523 gui=NONE
hi StatusLineNC guifg=#95a99f guibg=#272523 gui=NONE
hi Function guifg=#D0C5A9
hi Macro guifg=none
hi Operand guifg=#e0ad82
hi LineNr guifg=#87919d
hi Repeat guifg=#e67d74
hi Number guifg=#d699b5
hi Storage guifg=#e67d74
hi StorageClass guifg=#e67d74
hi Special guifg=#e67d74
hi SpecialChar guifg=#e67d74
hi Statement guifg=#e67d74
hi Structure guifg=#e67d74
hi Typedef guifg=#e67d74
hi Conditional guifg=#e67d74
hi cond guifg=#e67d74
hi Label guifg=#e67d74
hi link Boolean Number
hi link Bool Number
hi link cFloat Number
