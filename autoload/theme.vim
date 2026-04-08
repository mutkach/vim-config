" Lockfile path
let s:lockfile = expand('~/colorscheme.lock')

" Check lockfile and set background
function! theme#sync() abort
  if !filereadable(s:lockfile)
    return
  endif
  let l:content = trim(readfile(s:lockfile)[0])
  " Detect light/dark from theme name (contains 'Light' or 'ight')
  if l:content =~? 'light'
    set background=light
  else
    set background=dark
  endif
endfunction

" Start a timer to poll for changes (every 2 seconds)
function! theme#watch() abort
  call timer_start(2000, {-> theme#sync()}, {'repeat': -1})
endfunction
