" Red Dead Redemption 2 — outlaw sepia, dusty frontier, wanted poster warmth
scriptencoding utf-8

let s:N1 = ['#1a1208', '#d4a574', 52, 179, 'bold']
let s:N2 = ['#d4a574', '#3d2817', 179, 94, '']
let s:N3 = ['#e8c49a', '#2a1a0e', 180, 52, '']
let s:I1 = ['#1a1208', '#c9a227', 52, 178, 'bold']
let s:I2 = ['#c9a227', '#4a3020', 178, 94, '']
let s:I3 = ['#f5e6c8', '#2a1a0e', 230, 52, '']
let s:R1 = ['#f5e6c8', '#8b2500', 230, 124, 'bold']
let s:R2 = ['#8b2500', '#3d2817', 124, 94, '']
let s:R3 = ['#d4a574', '#1a1208', 179, 52, '']
let s:V1 = ['#1a1208', '#b8860b', 52, 136, 'bold']
let s:V2 = ['#b8860b', '#3d2817', 136, 94, '']
let s:V3 = ['#daa520', '#2a1a0e', 178, 52, '']
let s:IA = ['#6b5344', '#1a1208', 94, 52, '']
let s:IAb = ['#8b7355', '#2a1a0e', 137, 52, '']
let s:IAc = ['#a08060', '#3d2817', 137, 94, '']

call airline#popculture#build_palette('rdr2', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:I1, s:I2, s:I3],
      \ 'commandline': [s:N1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#f5e6c8', '#8b2500', 230, 124, 'bold']},
      \ 'insert_modified': {'airline_c': ['#c9a227', '#3d2817', 178, 94, 'bold']},
      \ 'visual_modified': {'airline_c': ['#daa520', '#8b2500', 178, 124, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#d4a574', '', 179, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#654321', s:I1[2], 94, 'bold']},
      \ 'accents': {
      \   'red': ['#8b2500', '', 124, 'bold'],
      \   'yellow': ['#c9a227', '', 178, ''],
      \ },
      \ })

function! airline#themes#rdr2#refresh() abort
  let p = g:airline#themes#rdr2#palette
  let stars = ['★', '★★', '★★★', '☠', '★']
  let s = stars[g:airline#popculture#frame_idx % len(stars)]
  " Pulse warm sunset on section B
  let step = g:airline#popculture#pulse
  let p.normal.airline_b[1] = airline#popculture#pulse_channel('#3d2817', step)
endfunction

call airline#popculture#finish('rdr2', {
      \ 'interval': 450,
      \ 'left_sep': '╱',
      \ 'right_sep': '╲',
      \ 'frames': ['★', '☆', '★', '☠', '♞', '★'],
      \ 'badges': ['🤠 Arthur', '🐴 Horse', '🏕 Camp', '💀 Wanted', '🌅 West'],
      \ 'mode_map': {
      \   '__': '—', 'n': '★ RIDE', 'i': '✎ SCRIBE', 'R': '⚔ DUEL',
      \   'c': '◎ CMD', 'v': '◇ LASSO', 'V': '◇ L-L', "\<C-V>": '◇ L-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Trail',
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

call airline#themes#rdr2#refresh()
