#!/usr/bin/env python3
"""Мокап игрового HUD (v66: единая панель статов+хотбар) через ImageMagick по геометрии AzerusHud.java.
GUI-окно 640x360, рендер x2 -> 1280x720. Запуск: python3 design/mockup_hud.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'hud_mockup.png'
SW, SH = 640, 360
S = 2
CW, CH = SW * S, SH * S

COL_BG = '#101418B8'
COL_BG_SOLID = '#101418'
COL_SLOT = '#18202A'
COL_BORDER = '#46566B'
COL_GOLD = '#FFD75E'
COL_WHITE = '#FFFFFF'
COL_GRAY = '#B9C2CE'
COL_GREEN = '#63E06B'
COL_RED = '#E5483C'
COL_XP = '#59D867'
COL_TRACK = '#3D9BFF'
COL_BARBG = '#00000073'
COL_BARHI = '#FFFFFF2E'

def measure(text, size, bold=False):
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    out = subprocess.run(['convert', '-font', font, '-pointsize', str(size),
                          'label:' + text, '-format', '%w', 'info:'],
                         capture_output=True, text=True)
    try:
        return int(out.stdout.strip())
    except ValueError:
        return len(text) * size // 2

args = ['convert', '-size', f'{CW}x{CH}', 'xc:#8fa8ba']

def rect(x, y, w, h, fill, stroke=None, sw=1):
    """GUI-координаты -> px x2."""
    a = ['-fill', fill, '-strokewidth', str(sw * S)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x*S},{y*S} {(x+w)*S-1},{(y+h)*S-1}']
    args.extend(a)

def text(x, y, s, col, size=15, align='start', bold=False):
    """y — верх текста (GUI), как drawText."""
    xp = x * S
    if align == 'end':
        xp -= measure(s, size, bold)
    elif align == 'middle':
        xp -= measure(s, size, bold) // 2
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    args.extend(['-font', font, '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{xp}+{y*S + int(size*0.85)}', s])

def panel(x, y, w, h):
    rect(x - 1, y - 1, w + 2, h + 2, COL_BORDER)
    rect(x, y, w, h, COL_BG)

def bar(x, y, w, h, frac, color):
    rect(x, y, w, h, COL_BARBG)
    fw = round(w * frac)
    if fw > 0:
        rect(x, y, fw, h, color)
        rect(x, y, fw, max(1, h // 2), COL_BARHI)

# --- фейковый мир: небо, деревья, земля ---
rect(0, 0, SW, 150, '#93aebf')
rect(0, 120, SW, 60, '#7d99a8')
for tx, tw, th in [(8, 90, 70), (150, 120, 84), (330, 100, 66), (500, 110, 78)]:
    rect(tx, 180 - th, tw, th, '#3a5530')
    rect(tx, 180 - th, tw, 8, '#47663c')
rect(0, 180, SW, 180, '#5d4f36')
rect(0, 180, SW, 26, '#6d5b40')
for gx in (40, 180, 300, 470, 560):
    rect(gx, 205, 70, 14, '#53462f')
# дальний домик слева
rect(24, 128, 64, 52, '#8a7a5c')
rect(18, 118, 76, 12, '#6e4a33')

# --- прицел ---
rect(315, 179, 4, 2, '#FFFFFFCC')
rect(321, 179, 4, 2, '#FFFFFFCC')
rect(319, 175, 2, 4, '#FFFFFFCC')
rect(319, 181, 2, 4, '#FFFFFFCC')

# --- главная панель: статы + хотбар одним блоком ---
bw, bh = 236, 58
bx, by = SW // 2 - bw // 2, SH - 26 - bh
rect(bx - 1, by - 1, bw + 2, SH - by + 2, COL_BORDER)
rect(bx, by, bw, SH - by, COL_BG)

# значок уровня
rect(bx + 6, by + 6, 40, 40, '#2A3547')
rect(bx + 6, by + 6, 40, 1, COL_GOLD)
rect(bx + 6, by + 45, 40, 1, COL_GOLD)
rect(bx + 6, by + 6, 1, 40, COL_GOLD)
rect(bx + 45, by + 6, 1, 40, COL_GOLD)
text(bx + 26, by + 17, '3', COL_GOLD, 18, 'middle', bold=True)
text(bx + 26, by + 32, 'УР.', COL_GRAY, 15, 'middle')

barX = bx + 56
barW = bw - 68
text(barX, by + 9, '❤', COL_RED, 15)
bar(barX + 13, by + 7, barW - 13, 11, 196 / 260, COL_RED)
text(bx + bw - 8, by + 9, '19.6 / 26', COL_WHITE, 15, 'end')
text(barX, by + 27, 'XP', COL_XP, 15)
bar(barX + 13, by + 25, barW - 13, 7, 342 / 600, COL_XP)
text(bx + bw - 8, by + 24, '342 / 600', COL_GRAY, 15, 'end')
text(barX, by + 42, '⛃ 1240', COL_GOLD, 15)

# хотбар внутри общей панели
statsBottom = by + bh
rect(bx, statsBottom, bw, 1, COL_BORDER)
hx, hy = SW // 2 - 91, SH - 22
items = [('#B8C4CE', None), ('#C89B5A', '6'), ('#C23B2E', '3'), ('#8A8F96', None),
         ('#7A6A54', None), ('#C23B2E', '4'), (None, None), (None, None), (None, None)]
for i in range(9):
    sx = hx + i * 20
    rect(sx, hy, 20, 22, COL_BG_SOLID)
    rect(sx + 1, hy + 1, 18, 20, COL_SLOT)
for i, (col, cnt) in enumerate(items):
    if col is None:
        continue
    ix, iy = hx + 3 + i * 20, hy + 3
    rect(ix, iy, 16, 16, col, '#1c1f24')
    rect(ix + 2, iy + 2, 6, 5, '#FFFFFF40')
    if cnt:
        text(ix + 15, iy + 8, cnt, COL_WHITE, 13, 'end')
sel = 2
sx, sy = hx - 1 + sel * 20, hy - 1
rect(sx, sy, 24, 1, COL_GOLD)
rect(sx, sy + 21, 24, 1, COL_GOLD)
rect(sx, sy, 1, 22, COL_GOLD)
rect(sx + 23, sy, 1, 22, COL_GOLD)

# --- трекер задания (стадия 1: Первые мобы, 4/10) ---
w = 236
x, y = SW - w - 10, 10
lines = 6
h = 8 + lines * 13 + 8
panel(x, y, w, h)
tx, ty = x + 10, y + 8
text(tx, ty, '✦ ЗАДАНИЕ', COL_GOLD)
ty += 13
text(tx, ty, 'Первые мобы', COL_WHITE)
ty += 13
text(tx, ty, 'Убей обычных тварей за городом', COL_GRAY)
ty += 13
text(tx, ty, '(белые имена у воды и полей)', COL_GRAY)
ty += 13
bar(tx, ty + 1, w - 20, 8, 4 / 10, COL_TRACK)
ty += 12
text(tx, ty, '4 / 10', COL_WHITE)

# --- индикатор дэша (готов) ---
dw, dh = 112, 20
dx, dy = SW - dw - 10, SH - dh - 10
panel(dx, dy, dw, dh)
text(dx + 8, dy + 6, 'ДЭШ [F]', COL_WHITE)
bar(dx + 58, dy + 7, dw - 66, 6, 1.0, COL_TRACK)

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:400] if r.returncode else 'ok -> ' + OUT)
