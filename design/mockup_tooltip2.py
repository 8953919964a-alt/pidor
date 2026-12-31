#!/usr/bin/env python3
"""Мокап тултипа в стиле Azerus/Cristalix (дизайн-концепт, НЕ текущий игровой вид): карточка с иконкой,
редкой рамкой, статистикой в две колонки и сегментами заточки. ImageMagick, GUI 640x360 x2.
Запуск: python3 design/mockup_tooltip2.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'tooltip2_mockup.png'
SW, SH = 640, 360
S = 2
CW, CH = SW * S, SH * S

def measure(text, size, bold=False):
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    out = subprocess.run(['convert', '-font', font, '-pointsize', str(size),
                          'label:' + text, '-format', '%w', 'info:'],
                         capture_output=True, text=True)
    try:
        return int(out.stdout.strip())
    except ValueError:
        return len(text) * size // 2

args = ['convert', '-size', f'{CW}x{CH}', 'xc:#5d4f36']

def rect(x, y, w, h, fill, stroke=None, sw=1, r=0):
    a = ['-fill', fill, '-strokewidth', str(sw * S)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    if r:
        a += ['-draw', f'roundrectangle {x*S},{y*S} {(x+w)*S-1},{(y+h)*S-1} {r*S},{r*S}']
    else:
        a += ['-draw', f'rectangle {x*S},{y*S} {(x+w)*S-1},{(y+h)*S-1}']
    args.extend(a)

def line(x1, y1, x2, y2, col, wpx):
    args.extend(['-fill', 'none', '-stroke', col, '-strokewidth', str(wpx),
                 '-draw', f'line {x1*S},{y1*S} {x2*S},{y2*S}'])

def text(x, y, s, col, size=15, align='start', bold=False):
    xp = x * S
    if align == 'end':
        xp -= measure(s, size, bold)
    elif align == 'middle':
        xp -= measure(s, size, bold) // 2
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    args.extend(['-font', font, '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{int(xp)}+{y*S + int(size*0.85)}', s])

# фон: мир + затемнение инвентаря
rect(0, 0, SW, 150, '#93aebf')
rect(0, 150, SW, 30, '#7d99a8')
for tx, tw, th in [(8, 90, 70), (150, 120, 84), (330, 100, 66), (500, 110, 78)]:
    rect(tx, 180 - th, tw, th, '#3a5530')
rect(0, 180, SW, 180, '#5d4f36')
rect(0, 0, SW, SH, '#0000008C')

# хотбар (ме context для тултипа)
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
placeholder(0, '#C89B5A', '6')
placeholder(1, '#C23B2E', '3')
ix, iy = hx + 3 * 20 + 1, hy + 1
line(ix + 13.5, iy + 2, ix + 6, iy + 12, '#D5DEE8', 6)
line(ix + 3.5, iy + 12.5, ix + 8.5, iy + 7.5, '#E8B33C', 4)
line(ix + 6, iy + 12, ix + 2.5, iy + 15.5, '#7A5A34', 5)

# ===== карточка Azerus-стиля =====
CARD_W, CARD_H = 248, 134
cx0 = ix + 16
cy0 = hy - CARD_H - 8
if cx0 + CARD_W > SW - 4:
    cx0 = ix - CARD_W - 2
# тень + панель со скруглением
rect(cx0 + 2, cy0 + 3, CARD_W, CARD_H, '#000000A0', None, 1, 4)
rect(cx0, cy0, CARD_W, CARD_H, '#141A22F2', '#8A6D2F', 1, 4)
rect(cx0, cy0, CARD_W, 2, '#FFD75E')  # золотой акцент сверху

# иконка предмета с рамкой редкости
icx, icy, ics = cx0 + 8, cy0 + 8, 34
rect(icx, icy, ics, ics, '#0D1117', '#FFD75E', 1, 3)
rect(icx + 3, icy + 3, ics - 6, ics - 6, '#1E2836')
# крупный силуэт меча
line(icx + 25, icy + 7, icx + 14, icy + 21, '#D5DEE8', 9)
line(icx + 8, icy + 24, icx + 17, icy + 15, '#E8B33C', 6)
line(icx + 14, icy + 21, icx + 8, icy + 28, '#7A5A34', 7)

tx = icx + ics + 8
text(tx, icy + 1, 'Клеймор шторма +3', '#FFAA00', 17, bold=True)
text(tx, icy + 14, 'Меч • Мечник', '#9AA7B8', 14)
# чип тира справа
chip = 'T3'
cw = measure(chip, 13, True) // S + 8
rect(cx0 + CARD_W - cw - 8, icy + 1, cw, 11, '#2A3547', '#8A6D2F', 1, 2)
text(cx0 + CARD_W - cw - 4, icy + 1, chip, '#FFD75E', 13, 'middle', bold=True)

# разделитель
dy = icy + ics + 7
rect(cx0 + 8, dy, CARD_W - 16, 1, '#3A3F4A')

# строки статов: подпись слева, значение справа
ROWS = [
    ('Физ. урон', '10.9', '#FF6B5E'),
    ('Крит', '15%', '#FFE75E'),
    ('Вампиризм', '15%', '#FF7A6B'),
]
ry = dy + 6
for label, val, col in ROWS:
    text(cx0 + 10, ry, label, '#C7D0DC', 15)
    text(cx0 + CARD_W - 10, ry, val, col, 15, 'end', bold=True)
    ry += 12

# заточка: подпись + сегменты 3/10
text(cx0 + 10, ry + 1, 'Заточка', '#C7D0DC', 15)
text(cx0 + CARD_W - 10, ry + 1, '+3', '#FFD75E', 15, 'end', bold=True)
seg_w, seg_h, gap = 17, 5, 3
sx = cx0 + 10
for i in range(10):
    col = '#FFD75E' if i < 3 else '#2A3547'
    stroke = '#8A6D2F' if i < 3 else '#3A3F4A'
    rect(sx, ry + 14, seg_w, seg_h, col, stroke, 1, 1)
    sx += seg_w + gap

# подвал-подсказка
fy = cy0 + CARD_H - 13
rect(cx0 + 8, fy - 4, CARD_W - 16, 1, '#3A3F4A')
text(cx0 + 10, fy, 'ЛКМ звездой по предмету — заточка', '#7E8CA0', 12)

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:400] if r.returncode else 'ok -> ' + OUT)
print(f'card at GUI ({cx0},{cy0}) size {CARD_W}x{CARD_H}')
