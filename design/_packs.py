import json, math
from collections import defaultdict

SRC = 'mod/eiv2spawn/src/main/resources/eiv2spawn/default_points.json'
CX, CZ = 991, 178          # повозка/спавн в городе — контент начинается ОТСЮДА за город
CITY_R = 65                # в этом радиусе точек нет (город чистый)
MIN_WHITE = 45             # мин. расстояние между центрами пачек белых
MIN_ELITE = 60             # элитки подальше друг от друга

d = json.load(open(SRC))
pts = d['points']

def distC(p):
    return math.hypot(p['x'] - CX, p['z'] - CZ)

pool = [p for p in pts if distC(p) >= CITY_R]
print('pool', len(pool), 'of', len(pts))

by = defaultdict(list)
for p in pool:
    by[p['typeId']].append(p)

centers = []
out = []

def far(x, z, dmin):
    return all(math.hypot(x - cx, z - cz) >= dmin for cx, cz in centers)

def choose(tid, lst, dmin):
    n2 = 0
    for p in lst:
        if n2 >= 3:
            break
        if not far(p['x'], p['z'], dmin):
            continue
        elite = bool(p.get('elite'))
        pack = 3 if elite else 10
        q = dict(p)
        q['key'] = 'pack%d_%d' % (tid, n2)
        q['pack'] = pack
        q['radius'] = 4 if elite else 5
        q['cap'] = pack
        out.append(q)
        centers.append((p['x'], p['z']))
        n2 += 1
    return n2

# элитки первыми — чтобы пачки белых не выдавили их по дистанции
elite_first = sorted(by.keys(), key=lambda t: (0 if any(p.get('elite') for p in by[t]) else 1, t))
lost = []
for tid in elite_first:
    lst = by[tid]
    lst.sort(key=lambda p: (0 if p['key'].startswith('road') else 1, distC(p)))
    elite = any(p.get('elite') for p in lst)
    dmin = MIN_ELITE if elite else MIN_WHITE
    if choose(tid, lst, dmin) == 0:
        lost.append(tid)
for tid in lost:  # фолбэк: ближе, но тип не теряем (квесты старых элиток!)
    lst = by[tid]
    if choose(tid, lst, 30) == 0:
        choose(tid, lst, 18)
for tid in sorted(by):
    pass
if False:
  for tid in []:
    lst = by[tid]
    # дорожные точки первыми (контент от повозки/дорог), затем ближайшие к городу
    lst.sort(key=lambda p: (0 if p['key'].startswith('road') else 1, distC(p)))
    elite = any(p.get('elite') for p in lst)
    pack = 3 if elite else 10
    dmin = MIN_ELITE if elite else MIN_WHITE
    maxpacks = 3
    n = 0
    for p in lst:
        if n >= maxpacks:
            break
        if not far(p['x'], p['z'], dmin):
            continue
        q = dict(p)
        q['key'] = 'pack%d_%d' % (tid, n)
        q['pack'] = pack
        q['radius'] = 4 if elite else 5
        q['cap'] = pack
        out.append(q)
        centers.append((p['x'], p['z']))
        n += 1
    if n == 0:
        print('WARN type', tid, 'lost all points (city exclusion)')

out.sort(key=lambda p: (p['lvl'], p['typeId']))
json.dump({'version': 5, 'points': out}, open(SRC, 'w'), ensure_ascii=False, indent=1)
print('packs:', len(out))
for q in out:
    print(q['key'], q['name'], 'lvl', q['lvl'], 'pack', q['pack'], 'at', q['x'], q['z'], 'distC', round(distC(q)))
# проверка непересечения
bad = 0
for i in range(len(out)):
    for j in range(i + 1, len(out)):
        a, b = out[i], out[j]
        if math.hypot(a['x'] - b['x'], a['z'] - b['z']) < 45:
            bad += 1
            print('CLOSE PAIR', a['key'], b['key'])
print('close pairs <45:', bad)
