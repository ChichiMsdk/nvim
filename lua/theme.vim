colorscheme gruber-darker
colorscheme gruber-chichi
" colorscheme chihab

hi PmenuSel blend=0

fun! C_colors()
  " syntax on
  " set syntax=c
  syntax match jaiCommentNote "@\s*\<\w\+\>" contained display
  syntax match jaiWarn "@\s*\<\(Warn\|Hack\|WARN\|HACK\|warn\|hack\|Incomplete\|incomplete\)\>"
  syntax match jaiNote "@\s*\<\(Note\|note\|Qst\|qst\|question\|Question\|?\)\>"
  syntax match jaiFixme "@\s*\<\(FixMe\|FIXME\|Fixme\|fixme\)\>"
  syntax match jaiHint "@\s*\<\(Hint\|HINT\|hint\)\>"
  syntax match jaiTodo "@\s*\<\(ToDo\|TODO\|todo\|Todo\)\>"
  syntax match jaiLineComment "//.*" contains=jaiCommentNote, jaiTodo, jaiHint, jaiFixme, jaiWarn, jaiNote
  syntax region jaiBlockComment start=/\v\/\*/ end=/\v\*\// contains=jaiBlockComment, jaiCommentNote, jaiTodo, jaiHint, jaiFixme, jaiWarn, jaiNote
  highlight def link jaiLineComment Comment
  highlight def link jaiBlockComment Comment
  highlight def link jaiCommentNote Todo

  hi jaiNote guifg=#96a6c8
  hi jaiHint guifg=#4e7b46
  hi jaiWarn guifg=#ebd35a
  hi jaiFixme guifg=#ff4444
  hi jaiTodo guifg=#f49116
  syn match winMacro "\<[A-Z][A-Za-z0-9_]*\>"
  syn match Global "\<g_[a-z0-9_]*\>"
  hi Global guifg=none
  syn match Function "\<\w*\ze("
  syn keyword cmType b8 u8 u16 u32 u64 i8 i16 i32 i64 f32 f64 _imax _umax
  hi link cmStruct cmType
  hi link cmType cType
  syn match cAttribute "\[\[\S*\]\]"
  hi link cAttribute Keyword
  " syn match winMacro "\<[A-Z_][A-Z_0-9]*\>"
  hi link winType cmType
  hi link winMacro Macro
  syn match D3D12Struct "\<D3D[0-9]\{0,2}\S*_[A-Za-z0-9_]*\>\**\s\+"
  syn match DXGIStruct "\<DXGI_[A-Za-z0-9_]*\>"
  syn match WinInterfaceMacro "\<I[A-Za-z0-9]*\> "
  hi link WinInterfaceMacro cmType
  hi link D3D12Struct cmType
  hi link DXGIStruct cmType

  syn match IID "\<&\{0,1}IID_[A-Za-z0-9_]*\>"
  syn match CLSID "\<&\{0,1}CLSID_[A-Za-z0-9_]*\>"
  hi link IID Number
  hi link CLSID Number

  syn match glmType "\<\(mat\|vec\)[0-9]\>"
  syn keyword glmType mat4 mat3 vec4 vec3
  hi link glmType cmType

  syn keyword myStorage thread_static force_inline global __force_inline EXTERN_C read_only internal
  hi link myStorage cStorageClass

  syn keyword moreBool TRUE FALSE true false success fail
  syn keyword moreConditional case default
  hi link moreBool Boolean
  hi link cond Boolean
  hi link moreConditional cConditional

  syn keyword moreKeywords sizeof typeof FT ND MU EXPORT countof offsetof _Generic
  hi link moreKeywords Keyword
  syn match Operand "\(&&\|||\|>=\|>\|<\|=\|==\|->\|&\|<=\|\*\)"
	hi link cUserLabel Macro
endfun

augroup c_colors
  autocmd!
  autocmd FileType *c* call C_colors()
augroup END
