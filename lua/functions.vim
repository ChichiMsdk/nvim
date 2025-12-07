function! Check_build_file()
  let file_list = glob("*.bat", 0, 1)
  if !empty(file_list)
    let file = file_list[0]
    if !empty(file)
      compiler! msvc
      let &makeprg=file
    endif
  endif
endfunction

fun! TrimWhitespace()
  let l:save = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:save)
endfun

function! Source_if_exists(source_path, options = ".;")
  let s:source_file = findfile(a:source_path, a:options)
  if !empty(s:source_file)
    execute 'source ' .s:source_file
  endif
endfunction

function! Source_file_type(source_path, options = ".;")
  let s:cwd = getcwd() ."\\"
  let s:source_file = findfile(s:cwd . a:source_path, a:options)
  if &filetype != "jai"
    return
  endif
  if !empty(s:source_file) 
    silent! execute 'source ' .s:source_file
  endif
endfunction

function! LastSearchCount(max_count = 90000, time_out = 50) abort
  try 
    let result = searchcount(#{recompute: 1, maxcount: a:max_count, timeout: a:time_out})
  catch
    return '[?/??]'
  endtry
  if result.incomplete ==# 1     " timed out
    return printf(' /%s [?/??]', @/)
  elseif result.incomplete ==# 2 " max count exceeded
    if result.total > result.maxcount && result.current > result.maxcount
      return printf(' /%s [>%d/>%d]', @/, result.current, result.total)
    elseif result.total > result.maxcount
      return printf(' /%s [%d/>%d]', @/, result.current, result.total)
    endif
  endif
  return printf(' /%s [%d/%d]', @/, result.current, result.total)
endfunction

" function! Cycle_buffer_list_mru(dir) " 1=forward, -1=backward
"   let l:list = getbufinfo({'buflisted': 1})
"   " Remove the current buffer
"
"   " sort from least to most
"   for entry in l:list
"     echomsg "Buffer: " .entry['bufnr'] " time: " .entry['lastused'] . " " .entry['name']
"   endfor
" endfunction
