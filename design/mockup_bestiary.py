#!/usr/bin/env python3
"""Мокап экрана бестиария напрямую через ImageMagick (rect/annotate), по координатам BestiaryScreen и данным BestiaryData."""
import re, subprocess, pathlib

src = pathlib.Path('mod/eiv2spawn/src/main/java/eiv2/spawn/BestiaryData.java').read_text(encoding='utf-8')
sec = src[src.index('ITEMS ='):src.index('MOBS =')]
entries = []
for ln in sec.split('\n'):
    if 'new Entry(' not in ln:
        continue
    strs = re.findall(r'"([^"]*)"', ln)
    if len(strs) >= 3:
        entries.append((strs[0], strs[1], strs[2], strs[3:]))
rows = entries[:11]
sel_name, sel_sub, sel_mat, sel_lines = entries[0]
print('items:', len(entries), '| selected:', sel_name)

S = 2
PW, PH = 440, 272
CW, CH = 1024, 660
PX, PY = (CW - PW * S) // 2, (CH - PH * S) // 2

def g(v):
    return int(round(v * S))

def measure(text, size):
    out = subprocess.run(['convert', '-font', 'DejaVu-Sans', '-pointsize', str(size),
                          'label:' + text, '-format', '%w', 'info:'],
                         capture_output=True, text=True)
    try:
        return int(out.stdout.strip())
    except ValueError:
        return len(text) * size // 2

args = ['convert', '-size', f'{CW}x{CH}', 'xc:#232b1e']
def bg_rect(x1, y1, x2, y2, col):
    args.extend(['-fill', col, '-stroke', 'none', '-draw', f'rectangle {x1},{y1} {x2},{y2}'])
def rect(x, y, w, h, fill, stroke=None, sw=1):
    a = ['-fill', fill, '-strokewidth', str(sw)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x},{y} {x + w - 1},{y + h - 1}']
    args.extend(a)
def text(x, y, s, col, size=17, align='start'):
    if align == 'end':
        x = x - measure(s, size)
    elif align == 'middle':
        x = x - measure(s, size) // 2
    args.extend(['-font', 'DejaVu-Sans', '-pointsize', str(size), '-fill', col,
                 '-stroke', 'none', '-annotate', f'+{int(x)}+{int(y)}', s])

# fake world bg + dim
bg_rect(0, 0, CW - 1, 199, '#3d4a33')
bg_rect(0, 380, CW - 1, CH - 1, '#2c3a22')
bg_rect(120, 300, 419, 389, '#31402a')
bg_rect(640, 260, 899, 379, '#2a3724')
bg_rect(0, 0, CW - 1, CH - 1, 'rgba(0,0,0,0.45)')

# panel
rect(PX, PY, PW * S, PH * S, '#14161CF2', '#8A6D2F', 2)
rect(PX + 2, PY + 2, PW * S - 4, 2, '#3A3F4A')

text(PX + g(10), PY + g(10) + 10, 'Бестиарий Эйвары', '#FFD75F', 18)
text(PX + g(PW - 10), PY + g(10) + 10, 'X — закрыть', '#8A8F9A', 17, 'end')

for label, col, tx, tw in [('▶ Предметы', '#FFD75F', 10, 136), ('Мобы', '#CFCFCF', 150, 136), ('Боссы', '#CFCFCF', 290, 140)]:
    rect(PX + g(tx), PY + g(22), g(tw), g(18), '#3F3F3F', '#101010', 2)
    rect(PX + g(tx) + 2, PY + g(22) + 2, g(tw) - 4, 2, '#6E6E6E')
    text(PX + g(tx + tw / 2), PY + g(22) + 23, label, col, 16, 'middle')

LX = PX + g(10)
rect(LX, PY + g(46), g(196 - 34), g(16), '#000000', '#A0A0A0', 2)
text(LX + 10, PY + g(46) + 22, 'Поиск...', '#5A5A5A', 16)
for i, arrow in enumerate(['↑', '↓']):
    by = PY + g(46) + i * g(9)
    rect(LX + g(196 - 30), by, g(14), g(8), '#3F3F3F', '#101010', 1)
    text(LX + g(196 - 23), by + 10, arrow, '#CFCFCF', 13, 'middle')

LY = PY + g(72)
for i, (name, sub, mat, _l) in enumerate(rows):
    ry = LY + i * g(16)
    if i == 0:
        rect(LX, ry - 2, g(196), g(16) - 2, '#3A3F4A')
    rect(LX + 4, ry + 1, 30, 30, '#4A4F5A', '#22252c', 2)
    rect(LX + 10, ry + 7, 18, 18, '#5A606C')
    nm = name if len(name) <= 26 else name[:25] + '…'
    text(LX + g(22), ry + 18, nm, '#FFD75F' if i == 0 else '#E8E8E8', 16)
text(LX, PY + g(PH - 10) + 8, f'{len(entries)} записей', '#8A8F9A', 16)

rect(PX + g(220) - g(6), PY + g(44), 2, g(PH - 56), '#3A3F4A')

cx = PX + g(220)
cw = g(210)
text(cx, PY + g(48) + 14, sel_name, '#FFD75F', 17)
text(cx, PY + g(48) + g(11) + 12, sel_sub, '#9DB2C8', 16)
rect(cx + cw - 72, PY + g(48) - 8, 62, 62, '#4A4F5A', '#22252c', 2)
rect(cx + cw - 60, PY + g(48) + 4, 38, 38, '#5A606C')
cy = PY + g(48) + g(30) + 12

def wrap(s, n=44):
    out, cur = [], ''
    for w in s.split(' '):
        if len(cur) + len(w) + 1 > n and cur:
            out.append(cur); cur = w
        else:
            cur = (cur + ' ' + w).strip()
    if cur: out.append(cur)
    return out or ['']

for line in sel_lines:
    if cy > PY + PH * S - 34: break
    if line == '':
        cy += g(5); continue
    for wl in wrap(line):
        text(cx, cy, wl, '#E8E8E8', 16)
        cy += g(10)

args.append('bestiary_mockup.png')
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, r.stderr[:400] if r.returncode else 'ok')
