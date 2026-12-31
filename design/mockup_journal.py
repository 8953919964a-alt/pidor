#!/usr/bin/env python3
"""Мокап журнала квестов (v73, клавиша J) + маркеры !/? над NPC на площади.
Запуск: python3 design/mockup_journal.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'journal_mockup.png'
CW, CH = 1280, 720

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

# фон-мир (верхняя половина — примерный горизонт), затемнение экрана
rect(0, 0, CW, 300, '#93aebf')
rect(0, 300, CW, 420, '#5d4f36')
for tx, tw, th in [(30, 230, 170), (380, 300, 200), (840, 250, 160), (1130, 130, 190)]:
    rect(tx, 430 - th, tw, th, '#3a5530')

# NPC-маркеры слева сверху (Cristalix-стиль): ! и ?
rect(60, 16, 300, 60, '#14161CF2', '#8A6D2F')
text(76, 26, 'Старейшина Ульрик', '#FFD75F', 22, bold=True)
text(76, 50, 'ПКМ: квесты  ?', '#FFD75F', 20, bold=True)
rect(60, 84, 300, 60, '#14161CF2', '#8A6D2F')
text(76, 94, 'Наставник Олаф', '#7CFC00', 22, bold=True)
text(76, 118, 'ПКМ: класс  !', '#FFD75F', 20, bold=True)

# панель журнала (440x264 в игре -> x2)
PW, PH = 880, 528
PX, PY = (CW - PW) // 2, CH - PH - 16
rect(PX, PY, PW, PH, '#14161CF2', '#8A6D2F', 2)
rect(PX + 2, PY + 2, PW - 4, 2, '#3A3F4A')
text(PX + 20, PY + 18, 'Журнал квестов', '#FFD75F', 26, bold=True)
text(PX + PW - 170, PY + 18, 'J — закрыть', '#8A8F9A', 20)
text(PX + 20, PY + 46, 'Задания — у Старейшины Ульрика на площади', '#8A8F9A', 19)

quests = [
    ('✔', '#63E06B', 'Первые мобы', '#8A8F9A'),
    ('✔', '#63E06B', 'Руки из озера', '#8A8F9A'),
    ('▶', '#FFD75E', 'Слабые элитки', '#FFD75E'),
    ('—', '#6B7585', 'Хранитель Маяка', '#E8E8E8'),
    ('—', '#6B7585', 'Боссы четвёртого ранга', '#E8E8E8'),
    ('—', '#6B7585', 'Левиафан-молодняк', '#E8E8E8'),
    ('—', '#6B7585', 'Врата в Бездну', '#E8E8E8'),
]
LY = PY + 96
for i, (g, gc, t, tc) in enumerate(quests):
    ry = LY + i * 40
    if i == 2:
        rect(PX + 20, ry - 2, 380, 36, '#3A3F4A')
    text(PX + 28, ry + 2, g, gc, 22, bold=True)
    text(PX + 60, ry + 2, t, tc, 22, bold=(i == 2))

rect(PX + 416, PY + 88, 2, PH - 100, '#3A3F4A')

DX = PX + 440
DW = PW - 464
text(DX, PY + 96, 'Слабые элитки', '#FFD75E', 26, bold=True)
text(DX, PY + 124, 'Активно', '#FFD75E', 21)
text(DX, PY + 150, 'Заказчик: Старейшина Ульрик', '#9DB2C8', 20)
for j, line in enumerate(['Убей Портового надзирателя или Стража', 'маяка (ур. 3, красные имена).']):
    text(DX, PY + 196 + j * 24, line, '#E8E8E8', 20)
# полоска прогресса 1/1
rect(DX, PY + 252, DW, 16, '#73000000')
rect(DX, PY + 252, DW, 16, '#3D9BFF')
rect(DX, PY + 252, DW, 8, '#2EFFFFFF')
text(DX, PY + 274, '1 / 1', '#63E06B', 20)
w = measure('1 / 1', 20)
text(DX + w + 6, PY + 274, '— можно сдавать', '#63E06B', 20)
text(DX, PY + 316, 'Награда:', '#9DB2C8', 20)
for j, line in enumerate(['85 XP · 100 монет · Звезда заточки ×1 ·', 'Хлеб ×4']):
    text(DX, PY + 340 + j * 24, line, '#FFD75F', 20)
for j, line in enumerate(['Цель — у Старейшины (можно сдавать, знак ?', 'над NPC).']):
    text(DX, PY + 404 + j * 24, line, '#8A8F9A', 20)

args.extend([OUT])
r = subprocess.run(args, capture_output=True, text=True)
print(r.returncode, r.stderr[-500:] if r.stderr else '')
