" Vim compiler file
" Compiler:         Jai
" Maintainer:       Raphael Luba <raphael@leanbyte.com>
" Latest Revision:  2020-10-05

if exists("current_compiler")
  finish
endif
let current_compiler="jai"

function! FindJaiEntrypoint(filename)
	let buildfile = 'first.jai'
	let buildfile2 = 'build.jai'
	if exists("g:jai_entrypoint")
		return g:jai_entrypoint
	else 
		if filereadable(buildfile)
			return buildfile
		else
      if filereadable(buildfile2)
        return buildfile2
      else 
        return a:filename
      endif
		endif
	endif
endfunction

function! FindJaiCompiler()
	if exists("g:jai_compiler")
		return g:jai_compiler
	else
		if has("win64") || has("win32") || has("win16")
			return "jai.exe"
		elseif executable("jai")
			return "jai"
		elseif has("mac")
			return "jai-macos"
		else
			return "jai-linux"
		endif
	endif
endfunction

" -x64 forces Jai's own x86-64 backend: only use it on x86-64 machines,
" otherwise (e.g. Apple Silicon) let the compiler pick its default backend.
" Override with g:jai_flags.
if !exists("s:jai_arch")
	let s:jai_arch = has("nvim")
		\ ? luaeval('(vim.uv or vim.loop).os_uname().machine')
		\ : trim(system('uname -m'))
endif

function! FindJaiFlags()
	if exists("g:jai_flags")
		return g:jai_flags
	endif
	return s:jai_arch =~? '^\(x86_64\|amd64\|x64\)$' ? "-quiet -x64" : "-quiet"
endfunction

function! GetJaiMakeprg()
    return FindJaiCompiler() . " " . FindJaiFlags() . " " . FindJaiEntrypoint(expand('%'))
endfunction

function! UpdateJaiMakeprg()
    let &l:makeprg=GetJaiMakeprg()
endfunction

call UpdateJaiMakeprg()

let s:cpo_save = &cpo
set cpo-=C

CompilerSet errorformat=
	\%f:%l\\,%c:\ Error:\ %m,
	\%f:%l\\,%c:\ %m,
	\%m\ (%f:%l),
execute "CompilerSet makeprg=" . escape(GetJaiMakeprg(), ' ')

let &cpo = s:cpo_save
unlet s:cpo_save
