let s:query = ''
let s:items = []

function! s:update(id)
  let filtered = empty(s:query) ? s:items : matchfuzzy(s:items, s:query)
  call popup_settext(a:id, empty(filtered) ? ['  (no matches)'] : filtered)
  call win_execute(a:id, 'normal! gg')
  call popup_setoptions(a:id, {'title': ' > ' . s:query . ' '})
endfunction

function! s:filter(id, key)
  if a:key =~ '^[[:print:]]$'
    let s:query .= a:key
    call s:update(a:id)
    return 1
  elseif a:key == "\<BS>" || a:key == "\<C-h>"
    let s:query = s:query[:-2]
    call s:update(a:id)
    return 1
  elseif a:key == "\<C-u>"
    let s:query = ''
    call s:update(a:id)
    return 1
  endif
  return popup_filter_menu(a:id, a:key)
endfunction

function! s:open_popup(items, callback)
  highlight FinderPopup ctermbg=black ctermfg=white
  highlight FinderPopupSel ctermbg=black ctermfg=white cterm=reverse
  let s:query = ''
  let s:items = a:items
  call popup_menu(a:items, {
    \ 'title': ' >  ',
    \ 'filter': function('s:filter'),
    \ 'callback': a:callback,
    \ 'minwidth': 60,
    \ 'maxwidth': 100,
    \ 'minheight': 15,
    \ 'maxheight': 20,
    \ 'pos': 'center',
    \ 'border': [],
    \ 'padding': [0, 1, 0, 1],
    \ 'highlight': 'FinderPopup',
    \ 'borderhighlight': ['FinderPopup'],
    \ })
endfunction

" --- Files ---

function! s:file_callback(id, result)
  if a:result > 0
    let lines = getbufline(winbufnr(a:id), 1, '$')
    if a:result <= len(lines)
      execute 'edit ' . fnameescape(trim(lines[a:result - 1]))
    endif
  endif
endfunction

function! finder#files()
  if executable('rg')
    let items = systemlist('rg --files 2>/dev/null')
  else
    let items = systemlist('find . -type f -not -path "*/.*"')
  endif
  if empty(items)
    echo 'No files found'
    return
  endif
  call s:open_popup(items, function('s:file_callback'))
endfunction

" --- Buffers ---

function! s:buf_callback(id, result)
  if a:result > 0
    let lines = getbufline(winbufnr(a:id), 1, '$')
    if a:result <= len(lines)
      let bufnum = str2nr(matchstr(lines[a:result - 1], '^\s*\zs\d\+'))
      execute 'buffer ' . bufnum
    endif
  endif
endfunction

function! finder#buffers()
  let bufs = getbufinfo({'buflisted': 1})
  if empty(bufs)
    echo 'No buffers'
    return
  endif
  let cur = bufnr('%')
  let alt = bufnr('#')
  let items = []
  for buf in bufs
    let f1 = buf.bufnr == cur ? '%' : (buf.bufnr == alt ? '#' : ' ')
    let f2 = !buf.loaded ? ' ' : (buf.hidden ? 'h' : 'a')
    let f3 = buf.changed ? '+' : ' '
    let name = empty(buf.name) ? '[No Name]' : fnamemodify(buf.name, ':~:.')
    call add(items, printf('%3d %s%s%s  %s', buf.bufnr, f1, f2, f3, name))
  endfor
  call s:open_popup(items, function('s:buf_callback'))
endfunction
