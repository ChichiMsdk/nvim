function! s:Select_tag()
  let l:word = expand("<cword>")
  if l:word == ''
    echomsg "No word under cursor"
    return
  endif
  echomsg l:word

  let l:stags = taglist('^'.l:word.'$')

  if empty(l:stags)
    echomsg "No tags found for: ".l:word
    return
  endif
  " try | silent exe 'tselect '.l:word | catch /.*/ | endtry
  exe 'tselect '.l:word
endfunction

function! s:Jump_to_tag()
  let l:current_word = expand("<cword>")
  " echomsg "Word: ".current_word
  if l:current_word == ''
    echomsg "No word under cursor"
    return
  endif

  let l:tags = taglist('^'.l:current_word.'$')

  if empty(l:tags)
    echomsg "No tags found for: ".l:current_word
    return
  endif

  let l:line_chosen = v:null
  for l:line_chosen in l:tags
    let l:selected_tags = l:line_chosen
    " Prioritize C function prototype tags
    if l:line_chosen.kind == 'p'
      break
    endif
  endfor

  if !exists("l:selected_tags")
    " echomsg "selected_tags was null"
    let l:selected_tags = l:tags[0]
  else
    if l:selected_tags is v:null
      silent exe 'tag '.l:current_word
    endif
  endif

  exe 'tag ' .l:selected_tags.name

  let l:selected_tags = v:null
endfunction

nnoremap <silent><c-]> :call <SID>Jump_to_tag()<cr>
nnoremap <silent><c-}> :call <SID>Select_tag()<cr>
