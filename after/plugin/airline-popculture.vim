" Activates pop-culture airline themes: animations, badges, themed symbols
scriptencoding utf-8

if !get(g:, 'loaded_airline', 0) && !get(g:, 'loaded_airline_themes', 0)
  " airline loads later; defer via autocmd
endif

function! s:popculture_on_theme() abort
  if airline#popculture#is_active()
    call airline#popculture#apply()
    " Tabline: animated spinner prefix when tabline extension is on
    if get(g:, 'airline#extensions#tabline#enabled', 0)
      let g:airline#extensions#tabline#left_sep = ' ' . airline#popculture#get_tab_spinner() . ' '
      let g:airline#extensions#tabline#left_alt_sep = '|'
    endif
  else
    call airline#popculture#stop()
  endif
endfunction

function! s:popculture_on_init() abort
  call airline#popculture#setup_parts()
  call s:popculture_on_theme()
endfunction

augroup AirlinePopculture
  autocmd!
  autocmd User AirlineAfterInit call s:popculture_on_init()
  autocmd User AirlineAfterTheme call s:popculture_on_theme()
  autocmd VimLeavePre * call airline#popculture#stop()
augroup END

" Convenience: switch theme with :AirlineTheme <name>
" Available: bioshock_infinite alien_isolation cyberpunk rdr2 death_stranding
"            doom_eternal kill_bill pulp_fiction alan_wake matrix
