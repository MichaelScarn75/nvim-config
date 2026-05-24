" DOOM Eternal — hellfire crimson, slayer rage, UAC industrial metal
scriptencoding utf-8

let s:N1 = ['#0a0a0a', '#ff2200', 16, 196, 'bold']
let s:N2 = ['#ff2200', '#1a0a0a', 196, 52, '']
let s:N3 = ['#ff6644', '#0d0d0d', 202, 16, '']
let s:I1 = ['#0a0a0a', '#ff8800', 16, 208, 'bold']
let s:I2 = ['#ff8800', '#1a0a0a', 208, 52, '']
let s:I3 = ['#ffcc88', '#0d0d0d', 222, 16, '']
let s:R1 = ['#ffffff', '#cc0000', 231, 160, 'bold']
let s:R2 = ['#cc0000', '#1a0a0a', 160, 52, '']
let s:R3 = ['#ff4444', '#0d0d0d', 203, 16, '']
let s:V1 = ['#0a0a0a', '#88ff00', 16, 118, 'bold']
let s:V2 = ['#88ff00', '#1a0a0a', 118, 52, '']
let s:V3 = ['#ccff66', '#0d0d0d', 191, 16, '']
let s:IA = ['#444444', '#0a0a0a', 238, 16, '']
let s:IAb = ['#662222', '#1a0a0a', 52, 52, '']
let s:IAc = ['#884444', '#0d0d0d', 88, 16, '']

call airline#popculture#build_palette('doom_eternal', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:N1, s:N2, s:N3],
      \ 'commandline': [s:I1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#ff2200', '#0d0d0d', 196, 16, 'bold']},
      \ 'insert_modified': {'airline_c': ['#ff8800', '#0d0d0d', 208, 16, 'bold']},
      \ 'visual_modified': {'airline_c': ['#88ff00', '#0d0d0d', 118, 16, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#ff2200', '', 196, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#ff4400', s:I1[2], 202, 'bold']},
      \ 'accents': {
      \   'red': ['#ff2200', '', 196, 'bold'],
      \   'green': ['#88ff00', '', 118, 'bold'],
      \ },
      \ })

function! airline#themes#doom_eternal#refresh() abort
  let p = g:airline#themes#doom_eternal#palette
  let hell = ['#ff2200', '#ff4400', '#ff6600', '#cc0000']
  let c = hell[g:airline#popculture#frame_idx % len(hell)]
  let p.normal.airline_a[1] = c
  let p.normal.airline_b[1] = hell[(g:airline#popculture#frame_idx + 2) % 4]
endfunction

call airline#popculture#finish('doom_eternal', {
      \ 'interval': 280,
      \ 'left_sep': '▶',
      \ 'right_sep': '◀',
      \ 'frames': ['🔥', '💀', '⚔', '👹', '🔥', '💥'],
      \ 'badges': ['😈 SLAYER', '🔥 Hell', '⚔ Rip & Tear', '💀 Demon', '⚡ BFG'],
      \ 'mode_map': {
      \   '__': '---', 'n': '☠ RIP', 'i': '⚔ TEAR', 'R': '💥 GLORY',
      \   'c': '◎ CMD', 'v': '◇ FURY', 'V': '◇ F-L', "\<C-V>": '◇ F-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': '⎇ UAC',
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

call airline#themes#doom_eternal#refresh()
