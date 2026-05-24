" BioShock Infinite — Columbia art-deco: sky brass, quantum gold, patriotic flare
scriptencoding utf-8

let s:N1 = ['#0a1628', '#f4e4bc', 17, 230, 'bold']
let s:N2 = ['#f4e4bc', '#1e4a6e', 230, 25, '']
let s:N3 = ['#87ceeb', '#0d2137', 117, 24, '']
let s:I1 = ['#0a1628', '#ffd700', 17, 220, 'bold']
let s:I2 = ['#ffd700', '#8b4513', 220, 94, '']
let s:I3 = ['#fff8dc', '#1a3a5c', 230, 25, '']
let s:R1 = ['#ffffff', '#c41e3a', 231, 160, 'bold']
let s:R2 = ['#ffffff', '#1e4a6e', 231, 25, '']
let s:R3 = ['#ff6b6b', '#0d2137', 203, 24, '']
let s:V1 = ['#0a1628', '#dc143c', 17, 160, 'bold']
let s:V2 = ['#dc143c', '#1e4a6e', 160, 25, '']
let s:V3 = ['#ffb6c1', '#0d2137', 211, 24, '']
let s:IA = ['#4a5568', '#1a202c', 242, 235, '']
let s:IAb = ['#718096', '#2d3748', 244, 236, '']
let s:IAc = ['#a0aec0', '#1a202c', 248, 235, '']

call airline#popculture#build_palette('bioshock_infinite', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:I1, s:I2, s:I3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#ffffff', '#c41e3a', 231, 160, 'bold']},
      \ 'insert_modified': {'airline_c': ['#ffffff', '#8b4513', 231, 94, 'bold']},
      \ 'visual_modified': {'airline_c': ['#ffffff', '#dc143c', 231, 160, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#ffd700', '', 220, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#cd853f', s:I1[2], 172, 'bold']},
      \ 'accents': {
      \   'red': ['#dc143c', '', 160, ''],
      \   'gold': ['#ffd700', '', 220, 'bold'],
      \   'blue': ['#87ceeb', '', 117, ''],
      \ },
      \ })

function! airline#themes#bioshock_infinite#refresh() abort
  let p = g:airline#themes#bioshock_infinite#palette
  let step = g:airline#popculture#pulse
  let bg = airline#popculture#pulse_channel('#1e4a6e', step)
  let fg = airline#popculture#pulse_channel('#f4e4bc', step)
  let p.normal.airline_b[1] = bg
  let p.normal.airline_b[0] = fg
endfunction

call airline#popculture#finish('bioshock_infinite', {
      \ 'interval': 380,
      \ 'left_sep': '▶',
      \ 'right_sep': '◀',
      \ 'frames': ['☀', '✦', '☁', '⚡', '∞', '◈'],
      \ 'badges': ['🏛 Columbia', '☁ Sky-Line', '⚡ Vigor', '🎵 Burial at Sea', '🔭 Monument'],
      \ 'tab_spin': ['☀', '✦', '☁', '⚡'],
      \ 'mode_map': {
      \   '__': '—', 'n': '◈ NORM', 'i': '✎ WRITE', 'R': '↻ REPL',
      \   'c': '⌘ CMD', 'v': '◇ VIS', 'V': '◇ V-L', "\<C-V>": '◇ V-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Sky',
      \   'readonly': '🔒 Prophet',
      \   'linenr': ' ☰ ',
      \   'maxlinenr': '∕',
      \   'dirty': '⚡',
      \   'notexists': '?',
      \   'paste': 'Φ AD',
      \   'crypt': '🔐',
      \   'spell': '✒',
      \   'whitespace': 'Ξ',
      \   'colnr': ' ℅:',
      \ },
      \ 'section_b': '%{airline#extensions#branch#get_head()}',
      \ })

call airline#themes#bioshock_infinite#refresh()
