#!/usr/bin/env python3
"""Мокап главного экрана: фон и логотип мода (title_bg/title_logo) + ванильные кнопки. ImageMagick.
Запуск: python3 design/mockup_title.py [выход.png]"""
import subprocess, sys, pathlib

OUT = sys.argv[1] if len(sys.argv) > 1 else 'title_mockup.png'
BG = 'mod/eiv2spawn/src/main/resources/assets/eiv2spawn/textures/gui/title_bg.png'
LOGO = 'mod/eiv2spawn/src/main/resources/assets/eiv2spawn/textures/gui/title_logo.png'
CW, CH = 1280, 720

def measure(text, size):
    out = subprocess.run(['convert', '-font', 'DejaVu-Sans', '-pointsize', str(size),
                          'label:' + text, '-format', '%w', 'info:'],
                         capture_output=True, text=True)
    try:
        return int(out.stdout.strip())
    except ValueError:
        return len(text) * size // 2

# шаг 1: фон 1280x720 отдельным файлом (иначе -resize ломает холст при композите)
subprocess.run(['convert', BG, '-resize', f'{CW}x{CH}^', '-gravity', 'center', '-extent', f'{CW}x{CH}',
                '/tmp/title_bg720.png'], check=True)
subprocess.run(['convert', LOGO, '-resize', '520x', '-fuzz', '8%', '-transparent', 'black', '/tmp/logo520.png'], check=True)
args = ['convert', '/tmp/title_bg720.png', '/tmp/logo520.png',
        '-gravity', 'North', '-geometry', '+0+20', '-composite',
        '-gravity', 'NorthWest']

def rect(x, y, w, h, fill, stroke=None, sw=2):
    a = ['-fill', fill, '-strokewidth', str(sw)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x},{y} {x + w - 1},{y + h - 1}']
    args.extend(a)

def text(x, y, s, col, size=19, align='start'):
    xp = x - measure(s, size) // 2 if align == 'middle' else x
    args.extend(['-font', 'DejaVu-Sans', '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{int(xp)}+{y + int(size * 0.85)}', s])

def button(x, y, w, h, label):
    rect(x, y, w, h, '#6F6F6F', '#1A1A1A')
    rect(x + 2, y + 2, w - 4, 2, '#A8A8A8')
    rect(x + 2, y + h - 4, w - 4, 2, '#3A3A3A')
    text(x + w // 2, y + (h - 19) // 2 - 4, label, '#FFFFFF', 19, 'middle')

cx = CW // 2
bw, bh = 400, 40
by = 362
button(cx - bw // 2, by, bw, bh, 'Одиночная игра')
button(cx - bw // 2, by + 52, bw, bh, 'Сетевая игра')
button(cx - bw - 6, by + 104, bw, bh, 'Настройки...')
button(cx + 6, by + 104, bw, bh, 'Выход')

text(14, CH - 34, 'Minecraft 1.21.4', '#CCCCCC', 16)
text(CW - 14 - measure('Эйвара II v72', 16), CH - 34, 'Эйвара II v72', '#CCCCCC', 16)

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:500] if r.returncode else 'ok -> ' + OUT)
