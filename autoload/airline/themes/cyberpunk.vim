" Cyberpunk 2077 — Night City neon: yellow, cyan, hot pink, chrome black
scriptencoding utf-8

let s:N1 = ['#0d0221', '#fcee0a', 53, 226, 'bold']
let s:N2 = ['#fcee0a', '#1a0a2e', 226, 54, '']
let s:N3 = ['#00f0ff', '#12001f', 51, 17, '']
let s:I1 = ['#0d0221', '#ff2a6d', 53, 198, 'bold']
let s:I2 = ['#ff2a6d', '#2d1b4e', 198, 54, '']
let s:I3 = ['#ff6ec7', '#0d0221', 213, 53, '']
let s:R1 = ['#0d0221', '#00f0ff', 53, 51, 'bold']
let s:R2 = ['#00f0ff', '#1a0a2e', 51, 54, '']
let s:R3 = ['#7df9ff', '#12001f', 123, 17, '']
let s:V1 = ['#fcee0a', '#ff2a6d', 226, 198, 'bold']
let s:V2 = ['#ff2a6d', '#1a0a2e', 198, 54, '']
let s:V3 = ['#00f0ff', '#0d0221', 51, 53, '']
let s:IA = ['#4a4a6a', '#0d0221', 60, 53, '']
let s:IAb = ['#6a6a8a', '#1a0a2e', 103, 54, '']
let s:IAc = ['#8a8aaa', '#12001f', 145, 17, '']

call airline#popculture#build_palette('cyberpunk', {
      \ 'normal': [s:N1, s:N2, s:N3],
      \ 'insert': [s:I1, s:I2, s:I3],
      \ 'replace': [s:R1, s:R2, s:R3],
      \ 'visual': [s:V1, s:V2, s:V3],
      \ 'inactive': [s:IA, s:IAb, s:IAc],
      \ 'terminal': [s:R1, s:R2, s:R3],
      \ 'commandline': [s:N1, s:N2, s:N3],
      \ 'normal_modified': {'airline_c': ['#fcee0a', '#ff2a6d', 226, 198, 'bold']},
      \ 'insert_modified': {'airline_c': ['#ff2a6d', '#0d0221', 198, 53, 'bold']},
      \ 'visual_modified': {'airline_c': ['#00f0ff', '#ff2a6d', 51, 198, 'bold']},
      \ 'inactive_modified': {'airline_c': ['#fcee0a', '', 226, '', '']},
      \ 'insert_paste': {'airline_a': [s:I1[0], '#bd00ff', s:I1[2], 129, 'bold']},
      \ 'accents': {
      \   'red': ['#ff2a6d', '', 198, 'bold'],
      \   'yellow': ['#fcee0a', '', 226, 'bold'],
      \   'blue': ['#00f0ff', '', 51, ''],
      \ },
      \ })

function! airline#themes#cyberpunk#refresh() abort
  let p = g:airline#themes#cyberpunk#palette
  let frames = ['#fcee0a', '#00f0ff', '#ff2a6d']
  let c = frames[g:airline#popculture#frame_idx % len(frames)]
  let p.normal.airline_a[1] = c
  let p.insert.airline_a[1] = frames[(g:airline#popculture#frame_idx + 1) % 3]
endfunction

call airline#popculture#finish('cyberpunk', {
      \ 'interval': 300,
      \ 'left_sep': '',
      \ 'right_sep': '',
      \ 'left_alt_sep': '',
      \ 'right_alt_sep': '',
      \ 'frames': ['▓', '▒', '░', '█', '▓', '▒'],
      \ 'badges': ['🌃 Night City', '⚡ Relic', '🦾 Chrome', '💊 BD', '🔫 Arasaka'],
      \ 'mode_map': {
      \   '__': '░░', 'n': '◈ NET', 'i': '⌨ HACK', 'R': '↯ OVR',
      \   'c': '◎ CMD', 'v': '◇ GLITCH', 'V': '◇ G-L', "\<C-V>": '◇ G-B',
      \   's': '§ SEL', 't': '▤ TERM',
      \ },
      \ 'symbols': {
      \   'branch': ' NC',
      \   'readonly': '',
      \   'linenr': ' ',
      \   'maxlinenr': '☰',
      \   'dirty': '⚡',
      \   'notexists': '∄',
      \   'paste': '∥',
      \   'crypt': '🔐',
      \   'spell': 'Ꞩ',
      \   'whitespace': 'Ξ',
      \   'colnr': ' ℅:',
      \ },
      \ })

call airline#themes#cyberpunk#refresh()
