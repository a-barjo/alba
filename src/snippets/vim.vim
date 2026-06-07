" vimscript example with common patterns
function! s:Greet(name) abort
  if a:name isnot# ''
    echo "Hello, " . a:name
  else
    echom "nobody to greet"
  endif
endfunction

let s:greeter = "world"
call s:Greet(s:greeter)

set tabstop=2 shiftwidth=2
