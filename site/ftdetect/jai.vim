function! Set_jai_tags()
	setl tags=./tags;,tags
	setl tags+=module_tags
	setl tags+=C:\jai\tags
  setl path=.,,,
  setl path+=./modules/**
  setl path+=C:/Modules/**
  setl path+=C:/jai/modules/**
  setl includeexpr=MyFindJaiModule(v:fname)
  setl include=^\s*\w*\s*[:]\\{0,2}\\s*#import "
endfunction

augroup jai_session
  au!
  au BufEnter,BufWritePost,BufNewFile,BufRead *.jai call Source_file_type("syntax.vim")
  au FileType jai call Source_file_type("syntax.vim")
  au BufNewFile,BufRead *.jai set filetype=jai
  au BufEnter,BufNewfile,BufRead *.jai call Set_jai_tags()
  au BufEnter,BufRead,BufNewFile *.jai compiler jai
augroup END
