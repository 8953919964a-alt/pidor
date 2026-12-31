#!/usr/bin/env python3
"""Мокап тултипа меча в инвентаре (статы из comp_item gen_eiv2.py, Клеймор шторма +3) через ImageMagick.
GUI 640x360 x2 -> 1280x720. Запуск: python3 design/mockup_tooltip.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'tooltip_mockup.png'
SW, SH = 640, 360
S = 2
CW, CH = SW * S, SH * S

def measure(text, size):
    out = subprocess.run(['convert', '-font', 'DejaVu-Sans', '-pointsize', str(size),
                          'label:' + text, '-format', '%w', 'info:'],
                         capture_output=True, text=True)
    try:
        return int(out.stdout.strip())
    except ValueError:
        return len(text) * size // 2

args = ['convert', '-size', f'{CW}x{CH}', 'xc:#5d4f36']

def rect(x, y, w, h, fill, stroke=None, sw=1):
    a = ['-fill', fill, '-strokewidth', str(sw * S)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x*S},{y*S} {(x+w)*S-1},{(y+h)*S-1}']
    args.extend(a)

def line(x1, y1, x2, y2, col, wpx):
    args.extend(['-fill', 'none', '-stroke', col, '-strokewidth', str(wpx),
                 '-draw', f'line {x1*S},{y1*S} {x2*S},{y2*S}'])

def text(x, y, s, col, size=15):
    args.extend(['-font', 'DejaVu-Sans', '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{x*S}+{y*S + int(size*0.85)}', s])

# фон: мир под затемнением открытого инвентаря
rect(0, 0, SW, 150, '#93aebf')
rect(0, 150, SW, 30, '#7d99a8')
for tx, tw, th in [(8, 90, 70), (150, 120, 84), (330, 100, 66), (500, 110, 78)]:
    rect(tx, 180 - th, tw, th, '#3a5530')
rect(0, 180, SW, 180, '#5d4f36')
rect(0, 0, SW, SH, '#0000008C')

# ванильный хотбар инвентаря (ячейки 18x18, шаг 20)
hx, hy = SW // 2 - 91, SH - 28
for i in range(9):
    sx = hx + i * 20
    rect(sx, hy, 18, 18, '#8B8B8B')
    rect(sx + 1, hy + 1, 16, 16, '#373737')
def placeholder(i, col, cnt=None):
    sx = hx + i * 20 + 1
    rect(sx, hy + 1, 16, 16, col, '#1c1f24')
    if cnt:
        text(sx + 16 - measure(cnt, 13) // S - 1, hy + 9, cnt, '#FFFFFF', 13)
placeholder(0, '#C89B5A', '6')   # хлеб
placeholder(1, '#C23B2E', '3')   # зелье

# меч в слоте 3 (силуэт: клинок/гарда/рукоять)
ix, iy = hx + 3 * 20 + 1, hy + 1
line(ix + 13.5, iy + 2, ix + 6, iy + 12, '#D5DEE8', 6)
line(ix + 3.5, iy + 12.5, ix + 8.5, iy + 7.5, '#E8B33C', 4)
line(ix + 6, iy + 12, ix + 2.5, iy + 15.5, '#7A5A34', 5)

# курсор-стрелка (GUI-координаты -> px)
cx, cy = ix + 19, iy - 15
pts = [(0,0),(0,13),(3.5,9.5),(6,15),(8.5,13.5),(6,8),(10,8)]
poly = ' '.join(f'{(cx+px)*S:.0f},{(cy+py)*S:.0f}' for px, py in pts)
args.extend(['-fill', '#FFFFFF', '-stroke', '#000000', '-strokewidth', '2', '-draw', f'polygon {poly}'])

# тултип меча: строки как в comp_item (цвета Minecraft)
LINES = [
    ('Клеймор шторма +3', '#FFAA00', 16),
    ('Меч • Мечник', '#AAAAAA', 15),
    ('', '#AAAAAA', 15),
    ('⚔ Физ. урон: 10.9', '#FF5555', 15),
    ('✸ Крит: 15%', '#FFFF55', 15),
    ('❤ Вампиризм: 15%', '#AA0000', 15),
    ('⬆ Заточка: +3', '#FFAA00', 15),
]
PADX, PADY, STEP = 7, 6, 10  # GUI
tw = max(measure(t, sz) for t, _c, sz in LINES) // S + PADX * 2
th = len(LINES) * STEP + PADY * 2
tx = ix + 14
ty = hy - th - 6
if tx + tw > SW - 4:
    tx = ix - tw - 2
rect(tx - 1, ty - 1, tw + 2, th + 2, '#25005A')
rect(tx, ty, tw, th, '#100010F0')
rect(tx, ty, tw, 1, '#5A2AE0')
rect(tx, ty, 1, th, '#5A2AE0')
rect(tx + tw - 1, ty, 1, th, '#28009A')
rect(tx, ty + th - 1, tw, 1, '#28009A')
ly = ty + PADY
for t, col, sz in LINES:
    if t:
        text(tx + PADX, ly, t, col, sz)
    ly += STEP

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:400] if r.returncode else 'ok -> ' + OUT)
print(f'tooltip at GUI ({tx},{ty}) size {tw}x{th}')
