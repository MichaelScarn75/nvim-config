" Alan Wake 2 — Pacific Northwest noir, flashlight beam, dark place corruption
scriptencoding utf-8

let s:N1 = ['#0a1210', '#e8e4d9', 23, 253, 'bold']
let s:N2 = ['#e8e4d9', '#1a2820', 253, 22, '']
let s:N3 = ['#a8c4a0', '#0d1814', 108, 23, '']
let s:I1 = ['#0a1210', '#f4d03f', 23, 220, 'bold']
let s:I2 = ['#f4d03f', '#1a2820', 220, 22, '']
let s:I3 = ['#fff8e7', '#0d1814', 230, 23, '']
let s:R1 = ['#0a1210', '#c0392b', 23, 160, 'bold']
let s:R2 = ['#c0392b', '#1a2820', 160, 22, '']
let s:R3 = ['#e74c3c', '#0d1814', 203, 23, '']
let s:V1 = ['#0a1210', '#1a5276', 23, 24, 'bold']
let s:V2 = ['#1a5276', '#1a2820', 24, 22, '']
let s:V3 = ['#85c1e9', '#0d1814', 117, 23, '']
let s:IA = ['#3d5c4a', '#0a1210', 65, 23, '']
let s:IAb = ['#5a7a68', '#1a2820', 66, 22, '']
let s:IAc = ['#7a9a88', '#0d1814', 72, 23, '']

call airline#popculture#build_palette('alan_wake', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:R1, s:R2, s:R3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#c0392b', '#0d1814', 160, 23, 'bold']},
      \ 'insert_modified': {'airline_c': ['#f4d03f', '#1a2820', 220, 22, 'bold']},
      \ 'visual_modified': {'airline_c': ['#1a5276', '#0d1814', 24, 23, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#f4d03f', '', 220, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#6b4423', s:I1[2], 94, 'bold']},
      \ 'accents': {
      \   'red': ['#c0392b', '', 160, 'bold'],
      \   'yellow': ['#f4d03f', '', 220, 'bold'],
      \ },
      \ })

function! airline#themes#alan_wake#refresh() abort
  let p = g:airline#themes#alan_wake#palette
  let step = g:airline#popculture#pulse
  " Flashlight flicker on insert section A
  let p.insert.airline_a[1] = step ? '#f4d03f' : '#fff8dc'
  let p.normal.airline_c[0] = step ? '#a8c4a0' : '#c8dcc0'
endfunction

call airline#popculture#finish('alan_wake', {
      \ 'interval': 420,
      \ 'left_sep': '▏',
      \ 'right_sep': '▕',
      \ 'frames': ['🔦', '🌲', '📻', '🌑', '✒', '🔦'],
      \ 'badges': ['🔦 Wake', '🌲 Bright Falls', '📻 Saga', '🌑 Dark Place', '✒ Manuscript'],
      \ 'mode_map': {
      \   '__': '···', 'n': '🔦 LIGHT', 'i': '✒ WRITE', 'R': '🌑 DARK',
      \   'c': '◎ CMD', 'v': '◇ CUT', 'V': '◇ C-L', "\<C-V>": '◇ C-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Page',
      \   'readonly': '🔒',
      \   'linenr': ' ☰ ',
      \   'maxlinenr': '∕',
      \   'dirty': '!',
      \   'notexists': '?',
      \   'paste': 'ρ',
      \   'crypt': '🔐',
      \   'spell': '✒',
      \   'whitespace': '▓',
      \   'colnr': ' ℅:',
      \ },
      \ })

call airline#themes#alan_wake#refresh()
