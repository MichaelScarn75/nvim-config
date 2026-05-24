" The Matrix — digital rain green, code terminal, red pill / blue pill
scriptencoding utf-8

let s:N1 = ['#000000', '#00ff41', 16, 46, 'bold']
let s:N2 = ['#00ff41', '#001a00', 46, 22, '']
let s:N3 = ['#39ff14', '#000000', 82, 16, '']
let s:I1 = ['#000000', '#00ff41', 16, 46, 'bold']
let s:I2 = ['#00ff41', '#003300', 46, 28, '']
let s:I3 = ['#7fff7f', '#000000', 120, 16, '']
let s:R1 = ['#000000', '#ff0040', 16, 196, 'bold']
let s:R2 = ['#ff0040', '#001a00', 196, 22, '']
let s:R3 = ['#ff6688', '#000000', 204, 16, '']
let s:V1 = ['#000000', '#0088ff', 16, 33, 'bold']
let s:V2 = ['#0088ff', '#001a00', 33, 22, '']
let s:V3 = ['#66ccff', '#000000', 117, 16, '']
let s:IA = ['#003300', '#000000', 22, 16, '']
let s:IAb = ['#006600', '#001a00', 28, 22, '']
let s:IAc = ['#009900', '#000000', 34, 16, '']

call airline#popculture#build_palette('matrix', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:N1, s:N2, s:N3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#00ff41', '#001a00', 46, 22, 'bold']},
      \ 'insert_modified': {'airline_c': ['#39ff14', '#000000', 82, 16, 'bold']},
      \ 'visual_modified': {'airline_c': ['#0088ff', '#000000', 33, 16, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#00ff41', '', 46, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#00aa00', s:I1[2], 28, 'bold']},
      \ 'accents': {
      \   'red': ['#ff0040', '', 196, 'bold'],
      \   'green': ['#00ff41', '', 46, 'bold'],
      \   'blue': ['#0088ff', '', 33, ''],
      \ },
      \ })

function! airline#themes#matrix#refresh() abort
  let p = g:airline#themes#matrix#palette
  let rain = ['#00ff41', '#00cc33', '#39ff14', '#00ff66', '#33ff33']
  let c = rain[g:airline#popculture#frame_idx % len(rain)]
  let p.normal.airline_a[1] = c
  let p.normal.airline_b[0] = c
  let p.normal.airline_c[0] = rain[(g:airline#popculture#frame_idx + 2) % 5]
endfunction

call airline#popculture#finish('matrix', {
      \ 'interval': 250,
      \ 'left_sep': '▌',
      \ 'right_sep': '▐',
      \ 'frames': ['0', '1', '0', '1', 'ﾊ', 'ﾐ'],
      \ 'badges': ['💊 Red Pill', '🔵 Blue Pill', '👁 Oracle', '⚡ Neo', '🕶 Agent'],
      \ 'tab_spin': ['0', '1', '0', '1', '1', '0'],
      \ 'mode_map': {
      \   '__': '00', 'n': '01 NEO', 'i': '10 HACK', 'R': '11 OVR',
      \   'c': '> SYS', 'v': '◇ SIM', 'V': '◇ S-L', "\<C-V>": '◇ S-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ Zion',
      \   'readonly': '🔒',
      \   'linenr': ' L:',
      \   'maxlinenr': '/',
      \   'dirty': '!',
      \   'notexists': '0',
      \   'paste': '1',
      \   'crypt': 'ENC',
      \   'spell': 'SPL',
      \   'whitespace': '0',
      \   'colnr': ' C:',
      \ },
      \ })

call airline#themes#matrix#refresh()
