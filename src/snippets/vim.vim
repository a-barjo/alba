augroup highlight_todos
   autocmd!
   autocmd BufRead,BufNewFile *.md,*.txt
      \  call matchadd('Todo', '\cTODO\|FIXME')
   autocmd BufWritePre *.md
      \  let g:word_count = wordcount()["words"]
      \| echom "Words: " . g:word_count
augroup END
