" Title:        semester_sessions
" Description:  A plugin to provide an example for creating Vim plugins.
" Last Change:  8 November 2021
" Maintainer:   Tunnel Thru Time <https://github.com/tunnelthrutime>

" Prevents the plugin from being loaded multiple times. If the loaded
" variable exists, do nothing more. Otherwise, assign the loaded
" variable and continue running this instance of the plugin.
if exists("g:loaded_semester_sessions")
    finish
endif
let g:loaded_semester_sessions = 1

" Exposes the plugin's functions for use as commands in Vim.
"command! -nargs=0 DisplayTime call semester_sessions#DisplayTime()
"command! -nargs=0 DefineWord call semester_sessions#DefineWord()
command! -nargs=0 ConcordiaDoubleSession call semester_sessions#DoubleSessionClass()
command! -nargs=0 ConcordiaSingleSession call semester_sessions#SingleSessionClass()
