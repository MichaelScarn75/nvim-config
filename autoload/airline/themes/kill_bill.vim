" Kill Bill — Bride yellow, blood red, black katana minimalism
scriptencoding utf-8

let s:N1 = ['#0a0a0a', '#f5d000', 16, 226, 'bold']
let s:N2 = ['#f5d000', '#1a1a1a', 226, 233, '']
let s:N3 = ['#fffacd', '#0a0a0a', 230, 16, '']
let s:I1 = ['#0a0a0a', '#ffffff', 16, 231, 'bold']
let s:I2 = ['#ffffff', '#1a1a1a', 231, 233, '']
let s:I3 = ['#f5f5f5', '#0a0a0a', 255, 16, '']
let s:R1 = ['#ffffff', '#cc0000', 231, 160, 'bold']
let s:R2 = ['#cc0000', '#1a1a1a', 160, 233, '']
let s:R3 = ['#ff6666', '#0a0a0a', 203, 16, '']
let s:V1 = ['#f5d000', '#cc0000', 226, 160, 'bold']
let s:V2 = ['#cc0000', '#1a1a1a', 160, 233, '']
let s:V3 = ['#ffcccc', '#0a0a0a', 224, 16, '']
let s:IA = ['#666666', '#0a0a0a', 244, 16, '']
let s:IAb = ['#999999', '#1a1a1a', 246, 233, '']
let s:IAc = ['#cccccc', '#0a0a0a', 251, 16, '']

call airline#popculture#build_palette('kill_bill', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:N1, s:N2, s:N3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#cc0000', '#0a0a0a', 160, 16, 'bold']},
      \ 'insert_modified': {'airline_c': ['#f5d000', '#1a1a1a', 226, 233, 'bold']},
      \ 'visual_modified': {'airline_c': ['#ffffff', '#cc0000', 231, 160, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#f5d000', '', 226, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#cc0000', s:I1[2], 160, 'bold']},
      \ 'accents': {
      \   'red': ['#cc0000', '', 160, 'bold'],
      \   'yellow': ['#f5d000', '', 226, 'bold'],
      \ },
      \ })

function! airline#themes#kill_bill#refresh() abort
  let p = g:airline#themes#kill_bill#palette
  let step = g:airline#popculture#pulse
  let p.normal.airline_a[1] = step ? '#f5d000' : '#ffee00'
  let p.visual.airline_a[0] = step ? '#f5d000' : '#ffffff'
endfunction

call airline#popculture#finish('kill_bill', {
      \ 'interval': 360,
      \ 'left_sep': '│',
      \ 'right_sep': '│',
      \ 'frames': ['⚔', '🩸', '💛', '☯', '⚔', '🎌'],
      \ 'badges': ['👰 Bride', '⚔ Hattori', '🩸 List', '☯ Pai Mei', '🎌 Tokyo'],
      \ 'mode_map': {
      \   '__': '—', 'n': '⚔ KILL', 'i': '✎ WRITE', 'R': '🩸 BLOOD',
      \   'c': '◎ CMD', 'v': '◇ CUT', 'V': '◇ C-L', "\<C-V>": '◇ C-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Clan',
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

call airline#themes#kill_bill#refresh()
