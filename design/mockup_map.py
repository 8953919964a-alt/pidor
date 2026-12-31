#!/usr/bin/env python3
"""Схема-карта расстановки: обзор локации (точки мобов, арены боссов) + зум площади с NPC. ImageMagick.
Запуск: python3 design/mockup_map.py [выход.png]"""
import subprocess, sys, json, pathlib

OUT = sys.argv[1] if len(sys.argv) > 1 else 'npc_map_mockup.png'
CW, CH = 1280, 720

NPCS = [  # из gen_eiv2.py NPCS: (имя, цвет, x, z, роль)
    ('Старейшина Ульрик', '#FFAA00', 988, 178, 'квесты'),
    ('Торговка Ярина', '#55FFFF', 996, 174, 'лавка'),
    ('Наставник Олаф', '#55FF55', 991, 186, 'класс'),
    ('Кузнец Дурин', '#FF5555', 984, 171, 'заточка'),
    ('Алхимик Ремиус', '#FF55FF', 1000, 182, 'крафты'),
    ('Архивариус Таль', '#FFFF55', 984, 189, 'база мобов/боссов'),
]
BOSSES = [  # из BossManager Defs: (имя, x, z)
    ('Хранитель Маяка', 991, 48), ('Страж Карьера', 914, 71), ('Громила Залива', 1070, 94),
    ('Хозяйка Глубин', 1040, 283), ('Архаэль', 902, 304),
]
SPAWN = (991, 178)
pts = json.load(open('mod/eiv2spawn/src/main/resources/eiv2spawn/default_points.json'))['points']

args = ['convert', '-size', f'{CW}x{CH}', 'xc:#10151C']

def rect(x, y, w, h, fill, stroke=None, sw=1):
    a = ['-fill', fill, '-strokewidth', str(sw)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', f'rectangle {x},{y} {x + w - 1},{y + h - 1}']
    args.extend(a)

def poly(points, fill, stroke=None, sw=1):
    a = ['-fill', fill, '-strokewidth', str(sw)]
    a += ['-stroke', stroke] if stroke else ['-stroke', 'none']
    a += ['-draw', 'polygon ' + ' '.join(f'{x},{y}' for x, y in points)]
    args.extend(a)

def text(x, y, s, col, size=18, bold=False, align='start'):
    font = 'DejaVu-Sans-Bold' if bold else 'DejaVu-Sans'
    extra = []
    if align == 'middle':
        extra = []
    args.extend(['-font', font, '-pointsize', str(size), '-fill', col, '-stroke', 'none',
                 '-annotate', f'+{int(x)}+{y + int(size * 0.85)}', s])

text(20, 8, 'Локация 1 — обзор', '#FFD75E', 22, bold=True)
text(600, 8, 'Городская площадь — NPC', '#FFD75E', 22, bold=True)

# --- левый обзор ---
OX, OY, OW, OH = 20, 44, 540, 620
rect(OX, OY, OW, OH, '#16202A', '#3A3F4A', 2)
X0, X1, Z0, Z1 = 880, 1120, -60, 330
sc = min((OW - 40) / (X1 - X0), (OH - 40) / (Z1 - Z0))
def omap(x, z):
    return OX + (OW - (X1 - X0) * sc) / 2 + (x - X0) * sc, OY + (OH - (Z1 - Z0) * sc) / 2 + (z - Z0) * sc
for gx in range(int(X0), int(X1) + 1, 50):
    a, b = omap(gx, Z0); c, d = omap(gx, Z1)
    rect(a, OY + 6, 1, OH - 12, '#232E3A')
for gz in range(int(Z0), int(Z1) + 1, 50):
    a, b = omap(X0, gz); c, d = omap(X1, gz)
    rect(OX + 6, b, OW - 12, 1, '#232E3A')
for p in pts:
    if 'x' in p and 'z' in p and X0 <= p['x'] <= X1 and Z0 <= p['z'] <= Z1:
        a, b = omap(p['x'], p['z'])
        rect(a - 1, b - 1, 3, 3, '#7A8CA0')
for nm, bx, bz in BOSSES:
    a, b = omap(bx, bz)
    poly([(a, b - 8), (a + 8, b), (a, b + 8), (a - 8, b)], '#E5483C')
    text(a + 12, b - 8, nm, '#FF9A8A', 16, bold=True)
a, b = omap(975, 165); c, d = omap(1010, 195)
rect(a, b, c - a, d - b, 'none', '#FFD75E', 2)
a, b = omap(*SPAWN)
poly([(a, b - 6), (a + 6, b), (a, b + 6), (a - 6, b)], '#63E06B')
text(OX + 12, OY + OH - 34, 'золотое — площадь · зелёный ромб — старт · красное — боссы', '#9AA7B8', 15)

# --- правый зум площади ---
ZX, ZY, ZW, ZH = 590, 44, 660, 620
rect(ZX, ZY, ZW, ZH, '#1A241C', '#3A3F4A', 2)
ZX0, ZX1, ZZ0, ZZ1 = 976, 1008, 164, 196
zsc = min((ZW - 40) / (ZX1 - ZX0), (ZH - 90) / (ZZ1 - ZZ0))
def zmap(x, z):
    return ZX + (ZW - (ZX1 - ZX0) * zsc) / 2 + (x - ZX0) * zsc, ZY + 30 + (z - ZZ0) * zsc
for gx in range(ZX0, ZX1 + 1, 4):
    a, b = zmap(gx, ZZ0)
    rect(a, ZY + 24, 1, (ZZ1 - ZZ0) * zsc, '#243028')
for gz in range(ZZ0, ZZ1 + 1, 4):
    a, b = zmap(ZX0, gz)
    rect(ZX + 14, b, (ZX1 - ZX0) * zsc, 1, '#243028')
# площадь
a, b = zmap(982, 169); c, d = zmap(1004, 191)
rect(a, b, c - a, d - b, '#2E3A2E', '#4A5A4A', 2)
a, b = zmap(*SPAWN)
poly([(a, b - 9), (a + 9, b), (a, b + 9), (a - 9, b)], '#63E06B')
text(a - 132, b + 18, 'Старт игрока', '#63E06B', 17, bold=True)
for nm, col, nx, nz, role in NPCS:
    a, b = zmap(nx, nz)
    rect(a - 8, b - 8, 16, 16, col, '#000000', 2)
    text(a + 13, b - 12, nm, col, 18, bold=True)
    text(a + 13, b + 8, role, '#9AA7B8', 15)
text(ZX + 12, ZY + ZH - 30, 'север — вверх; квадраты — NPC мода (Eiv2NpcEntity)', '#9AA7B8', 15)

args.append(OUT)
r = subprocess.run(args, capture_output=True, text=True)
print('convert rc=', r.returncode, (r.stderr or '')[:400] if r.returncode else 'ok -> ' + OUT)
