#!/usr/bin/env python3
"""Мокап окна Старейшины (сундучный GUI 54 слота: чёрные панели + книги-кнопки) и чат-диалога. ImageMagick, x3 окно.
Запуск: python3 design/mockup_elder.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'elder_mockup.png'
CW, CH = 1280, 720
S = 3  # масштаб окна GUI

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
    a = ['-fill', fill, '-strokewidth', str(sw)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x},{y} {x + w - 1},{y + h - 1}']
    args.extend(a)

def text(x, y, s, col, size=20, bold=False, align='start'):
    xp = x
    if align == 'middle':
        xp -= measure(s, size) // 2
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    args.extend(['-font', font, '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{int(xp)}+{y + int(size * 0.85)}', s])

# фон: мир, затемнение открытого контейнера
rect(0, 0, CW, 300, '#93aebf')
rect(0, 300, CW, 420, '#5d4f36')
for tx, tw, th in [(30, 230, 170), (380, 300, 200), (840, 250, 160), (1130, 130, 190)]:
    rect(tx, 430 - th, tw, th, '#3a5530')
rect(0, 0, CW, CH, '#00000070')

# окно контейнера 176x224 GUI x3
WW, WH = 176 * S, 224 * S
WX, WY = (CW - WW) // 2, (CH - WH) // 2 - 10
rect(WX - 3, WY - 3, WW + 6, WH + 6, '#5A5A5A')
rect(WX, WY, WW, WH, '#C6C6C6')
rect(WX, WY, WW, 2, '#FFFFFF')
rect(WX, WY + WH - 2, WW, 2, '#555555')
text(WX + 8 * S, WY + 5 * S, 'Старейшина Ульрик', '#3F3F3F', 21)

def slot(col, row):
    return WX + (8 + col * 18) * S, WY + (18 + row * 18) * S

def cell(x, y):
    rect(x, y, 18 * S, 18 * S, '#8B8B8B')
    rect(x + S, y + S, 16 * S, 16 * S, '#8B8B8B')
    rect(x + 2 * S, y + 2 * S, 14 * S, 14 * S, '#373737')

# сундучная часть 6 рядов: чёрные панели
for r in range(6):
    for c in range(9):
        x, y = slot(c, r)
        cell(x, y)
        rect(x + 2 * S, y + 2 * S, 14 * S, 14 * S, '#141414')
        rect(x + 2 * S, y + 2 * S, 14 * S, 2, '#2E2E2E')

def book(idx, label=None, above=False):
    r, c = divmod(idx, 9)
    x, y = slot(c, r)
    # книга: коричневый блок + белая страница
    rect(x + 4 * S, y + 3 * S, 10 * S, 12 * S, '#8A6B42', '#000000', 2)
    rect(x + 6 * S, y + 5 * S, 6 * S, 8 * S, '#E8E0C8')
    rect(x + 8 * S, y + 5 * S, 1 * S, 8 * S, '#B8A888')
    if label:
        w = measure(label, 19) + 16
        px = x + 9 * S - w // 2
        py = (y - 32) if above else (y + 17 * S + 4)
        rect(px, py, w, 26, '#20242E', '#8A6D2F', 2)
        text(x + 9 * S, py + 3, label, '#FFD75E', 19, align='middle', bold=True)

book(4, 'Задания', above=True)
book(13, 'Взять квест: Первые мобы')

# инвентарь игрока: 3 ряда + хотбар
for r in range(6, 10):
    for c in range(9):
        x, y = slot(c, r + (1 if r >= 9 else 0))
        cell(x, y)
# пара предметов в хотбаре игрока
hx, hy = slot(0, 10)
rect(hx + 4 * S, hy + 4 * S, 10 * S, 10 * S, '#C89B5A', '#000000', 2)
hx, hy = slot(1, 10)
rect(hx + 5 * S, hy + 3 * S, 8 * S, 12 * S, '#C23B2E', '#000000', 2)

# чат-диалог слева внизу
chatx, chaty, chatw = 18, CH - 216, 660
rect(chatx, chaty, chatw, 198, '#00000080')
text(chatx + 12, chaty + 10, 'Старейшина Ульрик:', '#FFAA00', 21, bold=True)
text(chatx + 12, chaty + 40, 'Лощины — мой дом тридцать лет. Залив кишит тварями,', '#FFFFFF', 21)
text(chatx + 12, chaty + 70, 'дорога к маяку мертва, а в глубине кто-то большой', '#FFFFFF', 21)
text(chatx + 12, chaty + 100, 'не спит. Начнём с простого: убей 10 обычных тварей', '#FFFFFF', 21)
text(chatx + 12, chaty + 130, 'за городом.', '#FFFFFF', 21)
text(chatx + 12, chaty + 162, '▶ Взять квест «Первые мобы»', '#FFFF55', 21, bold=True)

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:400] if r.returncode else 'ok -> ' + OUT)
