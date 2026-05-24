" Death Stranding 2 — chiral beach, BT strands, porters & the strand
scriptencoding utf-8

let s:N1 = ['#0a1628', '#a8d8ea', 17, 117, 'bold']
let s:N2 = ['#a8d8ea', '#1a3a52', 117, 24, '']
let s:N3 = ['#e8f4f8', '#0d2137', 231, 17, '']
let s:I1 = ['#0a1628', '#c9b037', 17, 178, 'bold']
let s:I2 = ['#c9b037', '#1a3a52', 178, 24, '']
let s:I3 = ['#f0e68c', '#0d2137', 228, 17, '']
let s:R1 = ['#0a1628', '#4a90a4', 17, 73, 'bold']
let s:R2 = ['#4a90a4', '#1a3a52', 73, 24, '']
let s:R3 = ['#87ceeb', '#0d2137', 117, 17, '']
let s:V1 = ['#0a1628', '#6b8cae', 17, 67, 'bold']
let s:V2 = ['#6b8cae', '#1a3a52', 67, 24, '']
let s:V3 = ['#b0c4de', '#0d2137', 146, 17, '']
let s:IA = ['#4a6a7a', '#0a1628', 67, 17, '']
let s:IAb = ['#6a8a9a', '#1a3a52', 73, 24, '']
let s:IAc = ['#8aaaba', '#0d2137', 109, 17, '']

call airline#popculture#build_palette('death_stranding', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:R1, s:R2, s:R3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#c9b037', '#1a3a52', 178, 24, 'bold']},
      \ 'insert_modified': {'airline_c': ['#a8d8ea', '#0d2137', 117, 17, 'bold']},
      \ 'visual_modified': {'airline_c': ['#6b8cae', '#0d2137', 67, 17, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#c9b037', '', 178, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#8b7355', s:I1[2], 137, 'bold']},
      \ 'accents': {
      \   'yellow': ['#c9b037', '', 178, 'bold'],
      \   'blue': ['#a8d8ea', '', 117, ''],
      \ },
      \ })

function! airline#themes#death_stranding#refresh() abort
  let p = g:airline#themes#death_stranding#palette
  let step = g:airline#popculture#pulse
  let p.normal.airline_a[1] = step ? '#a8d8ea' : '#c9b037'
  let p.normal.airline_c[0] = step ? '#e8f4f8' : '#b0d4e8'
endfunction

call airline#popculture#finish('death_stranding', {
      \ 'interval': 400,
      \ 'left_sep': '┊',
      \ 'right_sep': '┊',
      \ 'frames': ['🌧', '〰', '👤', '⚡', '📦', '🌊'],
      \ 'badges': ['📦 Porter', '〰 Strand', '👻 BT', '⏳ Chiral', '🏖 Beach'],
      \ 'mode_map': {
      \   '__': '···', 'n': '🚶 WALK', 'i': '📦 PACK', 'R': '↻ BRIDGE',
      \   'c': '◎ CMD', 'v': '◇ LINK', 'V': '◇ L-L', "\<C-V>": '◇ L-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Route',
      \   'readonly': '🔒',
      \   'linenr': ' ☰ ',
      \   'maxlinenr': '∕',
      \   'dirty': 'L!',
      \   'notexists': '?',
      \   'paste': 'ρ',
      \   'crypt': '🔐',
      \   'spell': '✒',
      \   'whitespace': 'Ξ',
      \   'colnr': ' ℅:',
      \ },
      \ })

call airline#themes#death_stranding#refresh()
