#!/usr/bin/env python3
"""Генератор BestiaryData.java (экран-бестиарий мода, клавиша X) из gen_eiv2.py + лут-таблиц датапака.
Запуск: python3 design/gen_bestiary.py  (датапак должен быть сгенерирован: python3 gen_eiv2.py)"""
import json, re, glob, pathlib

src = pathlib.Path('gen_eiv2.py').read_text(encoding='utf-8')

def jstr(s):
    return '"' + str(s).replace('\\', '\\\\').replace('"', '\\"') + '"'

def fmt10(t):
    t = int(t)
    return str(t // 10) if t % 10 == 0 else f"{t // 10}.{abs(t) % 10}"

def pct(c):
    return ('%g' % (c * 100)) + '%'

def cntstr(cnt):
    if cnt == (1, 1):
        return ''
    return f' ×{cnt[0]}' if cnt[0] == cnt[1] else f' ×{cnt[0]}-{cnt[1]}'

# ---------- ITEMS из it()/mat() ----------
items = {}
for m in re.finditer(r"^it\('([^']+)','([^']+)','([^']+)','([^']+)',(\d+),'([^']+)'(?:,\d+)?([^)]*)\)", src, re.M):
    iid, mat, name, color, tier, kind, rest = m.groups()
    kw = dict(re.findall(r"(\w+)=(-?[\d.]+)", rest or ''))
    def gi(k, kw=kw):
        try:
            return int(float(kw.get(k, '0')))
        except ValueError:
            return 0
    items[iid] = dict(mat=mat, name=name, tier=int(tier), kind=kind,
                      dp=gi('dp'), dm=gi('dm'), crit=gi('crit'), vamp=gi('vamp'), tag=gi('tag'),
                      par=gi('par'), marm=gi('marm'), res=gi('res'), hp=gi('hp'))
for ln in src.split('\n'):
    m = re.match(r"mat\('([^']+)','([^']+)','([^']+)','([^']+)'", ln)
    if m:
        iid, mat, name, color = m.groups()
        tm = re.search(r"tier=(\d+)", ln)
        items[iid] = dict(mat=mat, name=name, tier=int(tm.group(1)) if tm else 0, kind='mat',
                          dp=0, dm=0, crit=0, vamp=0, tag=0, par=0, marm=0, res=0, hp=0)

# ---------- MOBS / BOSSES ----------
def parse_section(start_marker, end_marker):
    sec = src[src.index(start_marker):src.index(end_marker, src.index(start_marker))]
    out = []
    for m in re.finditer(r"dict\(key='([^']+)',\s*et='([^']+)',\s*name='([^']+)',\s*lvl=(\d+),\s*hp=(\d+),.*?xp=(\d+),\s*money=(\d+)([^)]*)\)", sec, re.S):
        key, et, name, lvl, hp, xp, money, rest = m.groups()
        rm = re.search(r"resp=(\d+)", rest or '')
        out.append(dict(key=key, et=et, name=name, lvl=int(lvl), hp=int(hp), xp=int(xp), money=int(money),
                        elite='elite=True' in (rest or ''), resp=int(rm.group(1)) if rm else 0))
    return out

mobs = parse_section('MOBS={', 'BOSSES={')
bosses = parse_section('BOSSES={', 'ALLMOBS=')

# ---------- лут из JSON датапака ----------
loot_by_et = {}
for f in glob.glob('mod/eiv2spawn/src/main/resources/data/minecraft/loot_table/entities/*.json'):
    et = pathlib.Path(f).stem
    d = json.load(open(f, encoding='utf-8'))
    ents = []
    for pool in d.get('pools', []):
        for e in pool.get('entries', []):
            if e.get('type') != 'minecraft:item':
                continue
            ch = 1.0
            for c in e.get('conditions', []):
                if c.get('condition') == 'minecraft:random_chance':
                    ch = c.get('chance', 1.0)
            cnt = (1, 1); iid = None
            for fn in e.get('functions', []):
                if fn.get('function') == 'minecraft:set_components':
                    iid = fn.get('components', {}).get('minecraft:custom_data', {}).get('e2_item')
                if fn.get('function') == 'minecraft:set_count':
                    cv = fn.get('count')
                    if isinstance(cv, dict):
                        cnt = (int(cv.get('min', 1)), int(cv.get('max', 1)))
                    elif isinstance(cv, (int, float)):
                        cnt = (int(cv), int(cv))
            ents.append((ch, iid, e.get('name', '').split(':')[-1], cnt))
    ents.sort(key=lambda x: -x[0])
    loot_by_et[et] = ents

def item_name(iid):
    return items.get(iid, {}).get('name', iid or '?')

# ---------- рецепты CREC ----------
recipes = {}
for m in re.finditer(r"CR\('([^']+)','([^']+)',\[(.*?)\]\)", src):
    _rid, result, ingr = m.groups()
    parts = [(i, int(n)) for i, n in re.findall(r"\('([^']+)',(\d+)\)", ingr)]
    if parts:
        recipes.setdefault(result, []).append(parts)

SHOP = {'star_s': 'Мира — 60 монет', 'star_b': 'Мира — 250 монет',
        'bread2': 'Мира — 3 монеты', 'potion_hp': 'Мира — 12 монет'}

# ---------- арены боссов из BossManager ----------
bm = pathlib.Path('mod/eiv2spawn/src/main/java/eiv2/spawn/BossManager.java').read_text(encoding='utf-8')
locs = dict(re.findall(r'new Def\("(\w+)",\s*"[^"]+",\s*"[^"]+",\s*"([^"]+)"', bm))

# ---------- обратный индекс: предмет -> источники ----------
sources = {}
for mob in mobs + bosses:
    for ch, iid, mat, cnt in loot_by_et.get(mob['et'], []):
        if iid:
            sources.setdefault(iid, []).append((mob['name'], ch, cnt))
for iid in sources:
    sources[iid].sort(key=lambda x: -x[1])

KINDNAME = {'sword': 'Меч', 'axe': 'Топор', 'staff': 'Посох', 'helm': 'Броня', 'shield': 'Щит', 'mat': 'Материал'}

def item_lines(iid, it):
    L = []
    if it['dp']: L.append(f"Физ. урон: {fmt10(it['dp'])}")
    if it['dm']: L.append(f"Маг. урон: {fmt10(it['dm'])}")
    if it['crit']: L.append(f"Крит: {it['crit']}%")
    if it['vamp']: L.append(f"Вампиризм: {it['vamp']}%")
    if it['tag']: L.append(f"Метка: {it['tag']}%")
    if it['par']: L.append(f"Физ. броня: +{it['par']}")
    if it['marm']: L.append(f"Маг. броня: +{it['marm']}")
    if it['res']: L.append(f"Сопротивление: +{it['res']}")
    if it['hp']: L.append(f"Здоровье: +{it['hp']}")
    if it['kind'] in ('sword', 'axe', 'staff'):
        L.append("Затачивается до +10")
    L.append('')
    L.append('Получение:')
    srcs = sources.get(iid, [])[:3]
    for mobname, ch, cnt in srcs:
        L.append(f"• Дроп: {mobname} ({pct(ch)}){cntstr(cnt)}")
    for parts in recipes.get(iid, []):
        L.append("• Крафт: " + ', '.join(f"{item_name(i)} ×{n}" for i, n in parts))
    if iid in SHOP:
        L.append(f"• Покупка: {SHOP[iid]}")
    if not srcs and iid not in recipes and iid not in SHOP:
        L.append("• Дроп с мобов и боссов")
    return L

def mob_lines(m, is_boss):
    L = [f"HP: {m['hp']}", f"Опыт: {m['xp']} xp", f"Монеты: ~{m['money']}"]
    if is_boss:
        if m['resp']:
            L.append(f"Респаун: {m['resp']} сек")
        if m['key'] in locs:
            L.append(f"Арена: {locs[m['key']]}")
        L.append("Награда за первый килл полная, повторы: xp//5, монеты//3")
    L.append('')
    L.append('Дроп:')
    for ch, iid, mat, cnt in loot_by_et.get(m['et'], [])[:10]:
        L.append(f"• {item_name(iid) if iid else mat} — {pct(ch)}{cntstr(cnt)}")
    return L

def entry(name, sub, mat, lines):
    arr = ', '.join(jstr(x) for x in lines)
    return f"new Entry({jstr(name)}, {jstr(sub)}, {jstr(mat or '')}, new String[]{{{arr}}})"

out = []
out.append('package eiv2.spawn;')
out.append('')
out.append('import java.util.Arrays;')
out.append('import java.util.List;')
out.append('')
out.append('/** СГЕНЕРИРОВАНО design/gen_bestiary.py из gen_eiv2.py и лут-таблиц датапака. Не править вручную. */')
out.append('public class BestiaryData {')
out.append('    public static class Entry {')
out.append('        public final String name, sub, mat;')
out.append('        public final String[] lines;')
out.append('        public Entry(String name, String sub, String mat, String[] lines) {')
out.append('            this.name = name; this.sub = sub; this.mat = mat; this.lines = lines;')
out.append('        }')
out.append('    }')
out.append('')

items_sorted = sorted(items.items(), key=lambda kv: (kv[1]['tier'], kv[1]['kind'] == 'mat', kv[1]['name']))
out.append('    public static final List<Entry> ITEMS = Arrays.asList(')
for iid, it in items_sorted:
    sub = f"Тир {it['tier']}" if it['tier'] else KINDNAME.get(it['kind'], '')
    if it['tier'] and it['kind'] != 'mat':
        sub += f" • {KINDNAME.get(it['kind'], it['kind'])}"
    out.append(f"        {entry(it['name'], sub, it['mat'], item_lines(iid, it))}")
out.append('    );')
out.append('')

out.append('    public static final List<Entry> MOBS = Arrays.asList(')
for m in sorted(mobs, key=lambda x: (x['lvl'], x['name'])):
    sub = f"Уровень {m['lvl']}" + (' • Элитка' if m['elite'] else '')
    out.append(f"        {entry(m['name'], sub, '', mob_lines(m, False))}")
out.append('    );')
out.append('')

out.append('    public static final List<Entry> BOSSES = Arrays.asList(')
for m in sorted(bosses, key=lambda x: x['lvl']):
    bsub = f"Уровень {m['lvl']} • Босс"
    out.append(f"        {entry(m['name'], bsub, '', mob_lines(m, True))}")
out.append('    );')
out.append('}')

dst = pathlib.Path('mod/eiv2spawn/src/main/java/eiv2/spawn/BestiaryData.java')
lines = list(out)
for i in range(len(lines) - 1):
    if lines[i].lstrip().startswith('new Entry(') and lines[i + 1].lstrip().startswith('new Entry('):
        lines[i] += ','
dst.write_text('\n'.join(lines) + '\n', encoding='utf-8')
print(f"BestiaryData.java: items={len(items_sorted)} mobs={len(mobs)} bosses={len(bosses)} -> {dst}")
