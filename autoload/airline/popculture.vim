" Pop-culture airline themes — shared animation, symbols, and section helpers
" MIT License — custom themes for disconnect75's nvim config
scriptencoding utf-8

let g:airline#popculture#registry = get(g:, 'airline#popculture#registry', {})
let g:airline#popculture#frame_idx = 0
let g:airline#popculture#pulse = 0
let g:airline#popculture#timer = -1

let g:airline#popculture#themes = [
      \ 'bioshock_infinite', 'alien_isolation', 'cyberpunk', 'rdr2',
      \ 'death_stranding', 'doom_eternal', 'kill_bill', 'pulp_fiction',
      \ 'alan_wake', 'matrix',
      \ ]

function! airline#popculture#is_active() abort
  return index(g:airline#popculture#themes, get(g:, 'airline_theme', '')) >= 0
endfunction

" Build standard palette from mode triplets [a,b,c] plus optional overrides
function! airline#popculture#build_palette(name, spec) abort
  let p = {}
  let g:airline#themes#{a:name}#palette = p

  for mode in ['normal', 'insert', 'replace', 'visual', 'inactive', 'terminal', 'commandline']
    if has_key(a:spec, mode)
      let s = a:spec[mode]
      let p[mode] = airline#themes#generate_color_map(s[0], s[1], s[2])
    endif
  endfor

  for key in ['normal_modified', 'insert_modified', 'insert_paste', 'replace_modified',
        \ 'visual_modified', 'inactive_modified', 'insert_replace']
    if has_key(a:spec, key)
      let p[key] = a:spec[key]
    endif
  endfor

  if has_key(a:spec, 'accents')
    let p.accents = a:spec.accents
  endif

  if get(g:, 'loaded_ctrlp', 0) && has_key(a:spec, 'ctrlp')
    let c = a:spec.ctrlp
    let p.ctrlp = airline#extensions#ctrlp#generate_color_map(c[0], c[1], c[2])
  endif
endfunction

function! airline#popculture#register(name, config) abort
  let g:airline#popculture#registry[a:name] = a:config
endfunction

function! airline#popculture#get_frame() abort
  if !airline#popculture#is_active()
    return ''
  endif
  let cfg = g:airline#popculture#registry[g:airline_theme]
  let frames = get(cfg, 'frames', ['◉'])
  return frames[g:airline#popculture#frame_idx % len(frames)]
endfunction

function! airline#popculture#get_badge() abort
  if !airline#popculture#is_active()
    return ''
  endif
  let cfg = g:airline#popculture#registry[g:airline_theme]
  if has_key(cfg, 'badges')
    let b = cfg.badges
    return b[g:airline#popculture#frame_idx % len(b)]
  endif
  return get(cfg, 'badge', '')
endfunction

function! airline#popculture#get_tab_spinner() abort
  if !airline#popculture#is_active()
    return ''
  endif
  let cfg = g:airline#popculture#registry[g:airline_theme]
  let spin = get(cfg, 'tab_spin', ['⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏'])
  return spin[g:airline#popculture#frame_idx % len(spin)]
endfunction

function! airline#popculture#pulse_channel(hex, step) abort
  " Subtle brightness pulse for animated refresh() hooks
  let h = substitute(a:hex, '#', '', 'g')
  if strlen(h) != 6
    return a:hex
  endif
  let r = str2nr(h[0:1], 16)
  let g = str2nr(h[2:3], 16)
  let b = str2nr(h[4:5], 16)
  let d = a:step > 0 ? 18 : -18
  let r = max([0, min([255, r + d])])
  let g = max([0, min([255, g + d])])
  let b = max([0, min([255, b + d])])
  return printf('#%02x%02x%02x', r, g, b)
endfunction

function! airline#popculture#apply() abort
  if !airline#popculture#is_active()
    call airline#popculture#stop()
    return
  endif

  let theme = g:airline_theme
  let cfg = g:airline#popculture#registry[theme]

  if has_key(cfg, 'left_sep')
    let g:airline_left_sep = cfg.left_sep
    let g:airline_left_alt_sep = get(cfg, 'left_alt_sep', cfg.left_sep)
    let g:airline_right_sep = cfg.right_sep
    let g:airline_right_alt_sep = get(cfg, 'right_alt_sep', cfg.right_sep)
  endif

  if !exists('g:airline_symbols')
    let g:airline_symbols = {}
  endif
  if has_key(cfg, 'symbols')
    call extend(g:airline_symbols, cfg.symbols, 'force')
  endif

  if has_key(cfg, 'mode_map')
    let g:airline_mode_map = cfg.mode_map
  endif

  " Flashy section A: animated frame + badge + mode indicators
  let g:airline_section_a = airline#section#create([
        \ 'popculture_frame', ' ',
        \ 'popculture_badge', ' ',
        \ 'mode', ' ', 'paste', 'crypt', 'spell', 'iminsert',
        \ ])

  if has_key(cfg, 'section_b')
    let g:airline_section_b = cfg.section_b
  endif

  if has_key(cfg, 'section_c')
    let g:airline_section_c = cfg.section_c
  endif

  call airline#popculture#start()
endfunction

function! airline#popculture#tick(...) abort
  let g:airline#popculture#frame_idx += 1
  let g:airline#popculture#pulse = 1 - g:airline#popculture#pulse

  if !airline#popculture#is_active()
    call airline#popculture#stop()
    return
  endif

  let theme = g:airline_theme
  if exists('*airline#themes#' . theme . '#refresh')
    try
      call airline#themes#{theme}#refresh()
    catch
    endtry
  endif

  for win in range(1, winnr('$'))
    call airline#check_mode(win)
  endfor
  if exists(':AirlineRefresh')
    silent! AirlineRefresh!
  endif
endfunction

function! airline#popculture#start() abort
  call airline#popculture#stop()
  if !airline#popculture#is_active()
    return
  endif
  let cfg = g:airline#popculture#registry[g:airline_theme]
  let interval = get(cfg, 'interval', 350)
  let g:airline#popculture#timer = timer_start(interval, function('airline#popculture#tick'), {'repeat': -1})
endfunction

function! airline#popculture#stop() abort
  if get(g:, 'airline#popculture#timer', -1) > 0
    call timer_stop(g:airline#popculture#timer)
  endif
  let g:airline#popculture#timer = -1
endfunction

function! airline#popculture#setup_parts() abort
  call airline#parts#define_function('popculture_frame', 'airline#popculture#get_frame')
  call airline#parts#define_function('popculture_badge', 'airline#popculture#get_badge')
  call airline#parts#define_function('popculture_tabspin', 'airline#popculture#get_tab_spinner')
endfunction

function! airline#popculture#finish(name, config) abort
  call airline#popculture#register(a:name, a:config)
endfunction
