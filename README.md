# Vim config

## Custom popup finder (`autoload/finder.vim`)

`<Space>f` opens a fuzzy file picker. Files are listed via `rg --files` and filtered in real-time using `matchfuzzy()` as you type. Rendered in a Vim popup window.

`<Space>b` opens the same popup for listed buffers. Each line shows the buffer number, status flags (`%` current / `#` alternate, `a` active / `h` hidden, `+` unsaved), and the filename.

Both popups support `j`/`k` or arrow keys to navigate, `Enter` to open, `Esc` to dismiss, and `Ctrl-u` to clear the query.
