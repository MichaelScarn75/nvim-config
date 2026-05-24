" Pulp Fiction — retro diner noir, Royale with Cheese, briefcase gold
scriptencoding utf-8

let s:N1 = ['#1a1a1a', '#f5f5dc', 233, 230, 'bold']
let s:N2 = ['#f5f5dc', '#2d2d2d', 230, 236, '']
let s:N3 = ['#d4af37', '#0a0a0a', 178, 16, '']
let s:I1 = ['#1a1a1a', '#c41e3a', 233, 160, 'bold']
let s:I2 = ['#c41e3a', '#2d2d2d', 160, 236, '']
let s:I3 = ['#ff6b6b', '#0a0a0a', 203, 16, '']
let s:R1 = ['#f5f5dc', '#8b0000', 230, 124, 'bold']
let s:R2 = ['#8b0000', '#2d2d2d', 124, 236, '']
let s:R3 = ['#d4af37', '#0a0a0a', 178, 16, '']
let s:V1 = ['#1a1a1a', '#d4af37', 233, 178, 'bold']
let s:V2 = ['#d4af37', '#2d2d2d', 178, 236, '']
let s:V3 = ['#f5f5dc', '#0a0a0a', 230, 16, '']
let s:IA = ['#666666', '#1a1a1a', 244, 233, '']
let s:IAb = ['#999999', '#2d2d2d', 246, 236, '']
let s:IAc = ['#cccccc', '#0a0a0a', 251, 16, '']

call airline#popculture#build_palette('pulp_fiction', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:N1, s:N2, s:N3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#c41e3a', '#0a0a0a', 160, 16, 'bold']},
      \ 'insert_modified': {'airline_c': ['#d4af37', '#2d2d2d', 178, 236, 'bold']},
      \ 'visual_modified': {'airline_c': ['#f5f5dc', '#8b0000', 230, 124, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#d4af37', '', 178, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#d4af37', s:I1[2], 178, 'bold']},
      \ 'accents': {
      \   'red': ['#c41e3a', '', 160, 'bold'],
      \   'yellow': ['#d4af37', '', 178, 'bold'],
      \ },
      \ })

function! airline#themes#pulp_fiction#refresh() abort
  let p = g:airline#themes#pulp_fiction#palette
  let step = g:airline#popculture#pulse
  let p.normal.airline_c[0] = step ? '#d4af37' : '#f5f5dc'
endfunction

call airline#popculture#finish('pulp_fiction', {
      \ 'interval': 400,
      \ 'left_sep': '▸',
      \ 'right_sep': '◂',
      \ 'frames': ['💼', '🍔', '💉', '🔫', '☕', '💼'],
      \ 'badges': ['💼 Briefcase', '🍔 Royale', '💃 Mia', '🚗 Vega', '⏱ Watch'],
      \ 'mode_map': {
      \   '__': '···', 'n': '◆ NORM', 'i': '✎ TYPE', 'R': '↻ REPL',
      \   'c': '◎ CMD', 'v': '◇ CUT', 'V': '◇ C-L', "\<C-V>": '◇ C-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Job',
      \   'readonly': '🔒',
      \   'linenr': ' ☰ ',
      \   'maxlinenr': '∕',
      \   'dirty': '!',
      \   'notexists': '?',
      \   'paste': 'ρ',
      \   'crypt': '🔐',
      \   'spell': '✒',
      \   'whitespace': '·',
      \   'colnr': ' ℅:',
      \ },
      \ })

call airline#themes#pulp_fiction#refresh()
