#!/usr/bin/env python3
"""Мокап боя v74: неймплейты мобов, попапы урона (обычный/крит), вамп-хит +2.5, Капитан зовёт утопленников.
Запуск: python3 design/mockup_combat.py [выход.png]"""
import subprocess, sys

OUT = sys.argv[1] if len(sys.argv) > 1 else 'combat_mockup.png'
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

# мир: небо, вода, земля
rect(0, 0, CW, 330, '#93aebf')
rect(0, 330, CW, 140, '#2d5d8a')
rect(0, 470, CW, 250, '#5d4f36')

# моб 1: элитка с неймплейтом и попапами (центр)
EX, EY = 640, 520
rect(EX - 26, EY - 90, 52, 90, '#3c5a3c', '#1c2b1c')  # тело моба (условный силуэт)
seg = [('Lv3 ', '#E8E8E8'), ('Портовый надзиратель', '#FF5555'), (' ❤18/24', '#FF5555')]
tot = sum(measure(t, 24) for t, _ in seg)
cx = EX - tot // 2
for t, c in seg:
    text(cx, EY - 190, t, c, 24, bold=True)
    cx += measure(t, 24)
text(EX - 120, EY - 250, '-12', '#FFFFFF', 30, bold=True)
text(EX + 130, EY - 285, '-34', '#FFAA00', 34, bold=True)
# крит-искры
for dx, dy in [(-30, -150), (10, -170), (45, -140), (25, -120)]:
    rect(EX + dx, EY + dy, 10, 10, '#FFAA00')

# моб 2: обычная тварь слева (белое имя)
text(300, 330, 'Lv1 Прибрежный вор ❤6/10', '#FFFFFF', 22, bold=True, align='middle')
rect(274, 360, 52, 90, '#6b7c8c', '#33404c')
text(360, 400, '-5', '#FFFFFF', 26, bold=True)

# игрок справа: вамп-хит
text(980, 380, '+2.5', '#55FF55', 28, bold=True)
for dx, dy in [(-38, -160), (0, -175), (38, -158)]:
    rect(980 + dx, 380 + dy + 40, 12, 12, '#FF6B81')
rect(954, 430, 52, 90, '#7a5c3e', '#3e2f1e')

# чат: Капитан
rect(16, 596, 620, 108, '#14161C99')
text(28, 606, 'Капитан зовёт утопленников!', '#FF5555', 22, bold=True)
text(28, 636, '✔ Цель квеста выполнена! Возвращайся к Старейшине.', '#55FF55', 20)
text(28, 664, '[EIV2] v74 LOAD OK', '#55FF55', 20)

args.extend([OUT])
r = subprocess.run(args, capture_output=True, text=True)
print(r.returncode, r.stderr[-500:] if r.stderr else '')
