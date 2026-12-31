import json, random

P = 'mod/eiv2spawn/src/main/resources/eiv2spawn/default_points.json'
d = json.load(open(P, encoding='utf-8'))
pts = d['points']
have = {p['key'] for p in pts}
rng = random.Random(75)

MOBS = {
    12: dict(key='hoglin', et='hoglin', name='Шипастый вепрь', lvl=5, hp=46, pd=6, md=0, arm=2, spd=0.30, scale=1.1, elite=False, hand=''),
    13: dict(key='roadspider', et='spider', name='Дорожный паук', lvl=5, hp=40, pd=6, md=0, arm=0, spd=0.38, scale=1.0, elite=False, hand=''),
    14: dict(key='bonesentry', et='skeleton', name='Костяной страж', lvl=6, hp=50, pd=7, md=0, arm=1, spd=0.28, scale=1.0, elite=False, hand='minecraft:bow'),
    15: dict(key='frostskel', et='stray', name='Мёрзлый скелет', lvl=6, hp=56, pd=7, md=2, arm=1, spd=0.28, scale=1.0, elite=False, hand='minecraft:bow'),
    16: dict(key='magma', et='magma_cube', name='Магмовый слизень', lvl=6, hp=68, pd=8, md=0, arm=0, spd=0.24, scale=1.5, elite=False, hand=''),
    17: dict(key='bogman', et='bogged', name='Болотный мертвец', lvl=7, hp=62, pd=7, md=3, arm=1, spd=0.26, scale=1.0, elite=False, hand='minecraft:bow'),
    31: dict(key='zogchief', et='zoglin', name='Вождь Стада', lvl=7, hp=230, pd=11, md=0, arm=6, spd=0.30, scale=1.35, elite=True, hand=''),
    32: dict(key='frostpriest', et='illusioner', name='Мёрзлый жрец', lvl=7, hp=185, pd=6, md=9, arm=4, spd=0.26, scale=1.0, elite=True, hand='minecraft:bow'),
    33: dict(key='bogmother', et='elder_guardian', name='Матерь Топи', lvl=8, hp=265, pd=9, md=6, arm=6, spd=0.22, scale=1.2, elite=True, hand=''),
    34: dict(key='executioner', et='enderman', name='Теневой палач', lvl=8, hp=245, pd=12, md=0, arm=3, spd=0.34, scale=1.15, elite=True, hand=''),
    35: dict(key='abyssguard', et='guardian', name='Страж Бездны', lvl=9, hp=310, pd=10, md=8, arm=7, spd=0.26, scale=1.25, elite=True, hand=''),
}

def add(tid, x, y, z, cap, respawn):
    m = MOBS[tid]
    n = sum(1 for p in pts if p['typeId'] == tid)
    key = f"{m['key']}_p{n}"
    assert key not in have, key
    have.add(key)
    pts.append({
        'key': key, 'mob': 'minecraft:' + m['et'], 'typeId': tid, 'name': m['name'],
        'lvl': m['lvl'], 'hp': m['hp'], 'pd': m['pd'], 'md': m['md'], 'arm': m['arm'],
        'spd': m['spd'], 'scale': m['scale'], 'elite': m['elite'], 'hand': m['hand'],
        'chest': '', 'helmet': '', 'x': x, 'y': y, 'z': z,
        'cap': cap, 'trigger': 20, 'respawn': respawn, 'drop': 8,
    })

def scatter(tid, count, x0, x1, z0, z1, yb):
    for _ in range(count):
        add(tid, rng.randint(x0, x1), yb + rng.randint(-3, 3), rng.randint(z0, z1), 2, 30)

# белые новой границы: восток / запад+северные дороги / север / юг
scatter(12, 12, 1250, 1420, -40, 240, 68)    # hoglin восток
scatter(16, 12, 1260, 1430, 30, 260, 68)     # magma восток
scatter(13, 6, 600, 730, -40, 240, 68)       # spider запад
scatter(13, 6, 800, 1100, 395, 430, 68)      # spider северная дорога
scatter(14, 12, 770, 1170, 415, 550, 69)     # skeleton север
scatter(15, 12, 780, 1180, 425, 560, 69)     # stray север
scatter(17, 12, 840, 1140, -370, -235, 65)   # bogged юг

# элитки границы (cap 1, респавн 45с)
for tid, coords in {
    31: [(1300, 70, 60), (1360, 70, 120), (1280, 70, 150)],
    32: [(930, 68, 450), (1010, 68, 500), (890, 68, 520)],
    33: [(960, 64, -270), (1030, 64, -330), (920, 64, -340)],
    34: [(640, 68, 90), (690, 68, 150), (620, 68, 180)],
    35: [(1300, 68, -260), (1380, 68, -330), (1270, 68, -340)],
}.items():
    for x, y, z in coords:
        add(tid, x, y, z, 1, 45)

json.dump(d, open(P, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
from collections import Counter
c = Counter(p['typeId'] for p in pts)
print('total points:', len(pts))
print('new types:', {t: c[t] for t in (12, 13, 14, 15, 16, 17, 31, 32, 33, 34, 35)})
