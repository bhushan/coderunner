" CodeRunner.nvim - Vim commands
" Load plugin commands

if exists('g:loaded_coderunner')
  finish
endif
let g:loaded_coderunner = 1

" Commands
command! CodeRun lua require('coderunner').run_code()
command! CodeRunCustom lua require('coderunner').run_code_with_input()
command! CodeRunList lua require('coderunner').list_supported_languages()

" Default keybindings (only if not already mapped)
if !hasmapto('<Plug>CodeRun')
  nmap <silent> <leader>x <Plug>CodeRun
endif

if !hasmapto('<Plug>CodeRunCustom')
  nmap <silent> <leader>X <Plug>CodeRunCustom
endif

if !hasmapto('<Plug>CodeRunList')
  nmap <silent> <leader>xl <Plug>CodeRunList
endif

" Plug mappings
nnoremap <silent> <Plug>CodeRun :CodeRun<CR>
nnoremap <silent> <Plug>CodeRunCustom :CodeRunCustom<CR>
nnoremap <silent> <Plug>CodeRunList :CodeRunList<CR>
