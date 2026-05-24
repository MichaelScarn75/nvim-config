" Alien: Isolation — Sevastopol CRT, motion tracker, Weyland-Yutani industrial horror
scriptencoding utf-8

let s:N1 = ['#0a0a0a', '#33ff33', 16, 46, 'bold']
let s:N2 = ['#33ff33', '#1a1a1a', 46, 233, '']
let s:N3 = ['#66ff66', '#0d0d0d', 82, 16, '']
let s:I1 = ['#0a0a0a', '#ffcc00', 16, 220, 'bold']
let s:I2 = ['#ffcc00', '#262626', 220, 235, '']
let s:I3 = ['#ffff99', '#0d0d0d', 229, 16, '']
let s:R1 = ['#0a0a0a', '#ff3333', 16, 196, 'bold']
let s:R2 = ['#ff3333', '#1a1a1a', 196, 233, '']
let s:R3 = ['#ff9999', '#0d0d0d', 210, 16, '']
let s:V1 = ['#0a0a0a', '#ff6600', 16, 208, 'bold']
let s:V2 = ['#ff6600', '#1a1a1a', 208, 233, '']
let s:V3 = ['#ffcc99', '#0d0d0d', 222, 16, '']
let s:IA = ['#333333', '#0a0a0a', 238, 16, '']
let s:IAb = ['#33ff33', '#1a1a1a', 46, 233, '']
let s:IAc = ['#1a661a', '#0d0d0d', 28, 16, '']

call airline#popculture#build_palette('alien_isolation', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:N1, s:N2, s:N3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#ff3333', '#0d0d0d', 196, 16, 'bold']},
      \ 'insert_modified': {'airline_c': ['#ffcc00', '#0d0d0d', 220, 16, 'bold']},
      \ 'visual_modified': {'airline_c': ['#ff6600', '#0d0d0d', 208, 16, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#33ff33', '', 46, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#996600', s:I1[2], 172, 'bold']},
      \ 'accents': {
      \   'red': ['#ff3333', '', 196, 'bold'],
      \   'yellow': ['#ffcc00', '', 220, ''],
      \ },
      \ })

function! airline#themes#alien_isolation#refresh() abort
  let p = g:airline#themes#alien_isolation#palette
  let step = g:airline#popculture#pulse
  let fg = step ? '#33ff33' : '#44ff44'
  let p.normal.airline_a[1] = fg
  let p.normal.airline_a[0] = '#0a0a0a'
endfunction

call airline#popculture#finish('alien_isolation', {
      \ 'interval': 420,
      \ 'left_sep': '▌',
      \ 'right_sep': '▐',
      \ 'frames': ['●', '◐', '◑', '◒', '◓', '○'],
      \ 'badges': ['📡 MOTION', '👽 XENO', '🏭 Sevastopol', '⚠ NOISE', '🔦 FLARE'],
      \ 'mode_map': {
      \   '__': '---', 'n': '● SCAN', 'i': '▶ HACK', 'R': '⚠ OVER',
      \   'c': '> SYS', 'v': '◈ MARK', 'V': '◈ M-L', "\<C-V>": '◈ M-B',
      \   's': '◎ SEL', 't': '▣ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ W-Y',
      \   'readonly': '🔒 LOCK',
      \   'linenr': ' L:',
      \   'maxlinenr': '/',
      \   'dirty': '!',
      \   'notexists': '?',
      \   'paste': 'PST',
      \   'crypt': 'ENC',
      \   'spell': 'SPL',
      \   'whitespace': '▓',
      \   'colnr': ' C:',
      \ },
      \ })

call airline#themes#alien_isolation#refresh()
