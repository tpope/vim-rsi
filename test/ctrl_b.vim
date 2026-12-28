" Run with vim -Nu NONE -i NONE -n -es -S test/ctrl_b.vim
set nocompatible backspace=indent,eol,start
source plugin/rsi.vim

function! s:check(lines, keys, expected) abort
  enew!
  call setline(1, a:lines)
  call feedkeys(a:keys, 'xt')
  call assert_equal(a:expected, getline(1, '$'))
endfunction

call s:check(['bar', ''], "GA\<C-B>X\<Esc>", ['barX'])
call s:check(['bar', '   '], "GA\<C-B>X\<Esc>", ['barX'])
call s:check(['bar', 'tail'], "G0i\<C-B>X\<Esc>", ['bar', 'Xtail'])
call s:check(['', ''], "GA\<C-B>X\<Esc>", ['X'])
call s:check(['abc'], "A\<C-B>X\<Esc>", ['abXc'])
if !empty(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!
