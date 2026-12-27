#!/usr/bin/env python3
"""
Архивариус (dg/p0..p9): перегенерация страниц «базы данных» из актуальных данных датапака.
Источники: spawn/*.mcfunction (статы мобов), kill/*.mcfunction + loot_table/mob/*.json (дроп мобов),
boss/*/spawn|dead + drop/u_* (боссы), elite/make|dead (элитки), drop/t1-t5 (карточки вещей).
На каждой карточке моба/босса: HP, урон, броня + дроп (при наведении).
"""
import glob, json, os, re

F = "datapacks/eivar/data/eivar/function"
LT = "datapacks/eivar/data/eivar/loot_table"

def num(s):
    v = float(s)
    return str(int(v)) if v == int(v) else f"{v:.2f}".rstrip("0").rstrip(".")
def pct(x):
    v = x * 100
    return str(int(round(v))) if abs(v - round(v)) < 1e-9 else num(v)
def chance_from_range(rng):
    rng = rng.strip()
    m = re.fullmatch(r"\.\.(\d+)", rng)
    if m: return int(m.group(1))
    m = re.fullmatch(r"(\d+)\.\.", rng)
    if m: return 101 - int(m.group(1))
    m = re.fullmatch(r"(\d+)\.\.(\d+)", rng)
    if m: return int(m.group(2)) - int(m.group(1)) + 1
    m = re.fullmatch(r"(\d+)", rng)
    if m: return 1
    raise ValueError(rng)

# ---------------------------------------------------------------- data: mobs
mobs = {}
for f in sorted(glob.glob(f"{F}/spawn/*.mcfunction")):
    for l in open(f):
        if "summon minecraft:" not in l or "CustomName" not in l: continue
        etype = re.search(r"summon minecraft:([a-z_]+)", l).group(1)
        tag = re.search(r'"(m_[a-z0-9_]+)"', l).group(1)
        name = re.search(r'"text":"([^"]+)"', l.split("CustomName", 1)[1]).group(1)
        lvl = int(re.search(r"\[(\d+)\]", name).group(1))
        hp = re.search(r"Health:([\d.]+)", l).group(1)
        def attr(n):
            m = re.search(rf'id:"minecraft:{n}",base:([\d.]+)', l)
            return m.group(1) if m else "0"
        rec = {"etype": etype, "tag": tag, "name": name, "lvl": lvl, "hp": hp,
               "dmg": attr("attack_damage"), "armor": attr("armor"), "tough": attr("armor_toughness"),
               "early": '"early"' in l}
        key = (name, tag)
        if key in mobs:
            assert all(str(mobs[key][k]) == str(rec[k]) for k in ("etype", "hp", "dmg", "armor")), (key, mobs[key], rec)
        else:
            mobs[key] = rec
MOBS = sorted(mobs.values(), key=lambda r: (r["lvl"], r["name"]))
print(f"mob variants: {len(MOBS)}")

def parse_loot(mid):
    d = json.load(open(f"{LT}/mob/{mid}.json"))
    out = []
    for pool in d["pools"]:
        chance = 1.0
        for c in pool.get("conditions", []):
            if c.get("condition") == "minecraft:random_chance": chance = c["chance"]
        for e in pool["entries"]:
            nm, cnt = None, None
            for fn in e.get("functions", []):
                if fn["function"] == "minecraft:set_components":
                    cn = fn["components"].get("minecraft:custom_name")
                    if cn: nm = json.loads(cn)["text"] if isinstance(cn, str) else cn["text"]
                elif fn["function"] == "minecraft:set_count":
                    cnt = fn["count"]
            if nm is None: nm = e.get("name", "?").replace("minecraft:", "")
            out.append((nm, chance, cnt))
    return out

def parse_kill(tag):
    path = f"{F}/kill/{tag[2:]}.mcfunction"
    txt = open(path).read()
    xp = int(re.search(r"amt set value (\d+)", txt).group(1))
    money = int(re.search(r"add @s money (\d+)", txt).group(1))
    loot_id = re.search(r"loot eivar:mob/([a-z0-9_]+)", txt).group(1)
    g = re.search(r"#l tmp matches \.\.(\d+) run function eivar:drop/t(\d)", txt)
    gear = (int(g.group(2)), int(g.group(1))) if g else None
    s = re.search(r"#st tmp matches \.\.(\d+)", txt)
    star = int(s.group(1)) if s else None
    return {"xp": xp, "money": money, "loot": parse_loot(loot_id), "gear": gear, "star": star}

for m in MOBS:
    m["kill"] = parse_kill(m["tag"])

# ---------------------------------------------------------------- data: bosses
def parse_boss(boss):
    spawn = open(f"{F}/boss/{boss}/spawn.mcfunction").read()
    sline = None
    for l in spawn.splitlines():
        if "summon minecraft:" in l and f'"b_{boss}"' in l:
            sline = l; break
    assert sline, boss
    name = re.search(r'"text":"([^"]+)"', sline.split("CustomName", 1)[1]).group(1)
    lvl = int(re.search(r"\[(\d+)\]", name).group(1))
    hp = re.search(r"Health:([\d.]+)", sline).group(1)
    def attr(n):
        m = re.search(rf'id:"minecraft:{n}",base:([\d.]+)', sline)
        return m.group(1) if m else "0"
    dmg, armor, tough = attr("attack_damage"), attr("armor"), attr("armor_toughness")
    for mm in re.finditer(rf"minecraft:(armor|armor_toughness) base set ([\d.]+)", spawn):
        if mm.group(1) == "armor": armor = mm.group(2)
        else: tough = mm.group(2)
    dead = open(f"{F}/boss/{boss}/dead.mcfunction").read()
    xp = int(re.search(r"amt set value (\d+)", dead).group(1))
    money = int(re.search(r"add @s money (\d+)", dead).group(1))
    firsts = []
    stars = 0; bch = None; bcnt = 0
    for l in dead.splitlines():
        if "run give" not in l: continue
        nm = re.search(r'"text":"([^"]+)"', l)
        if "tag=got_" in l and nm: firsts.append(nm.group(1))
        cntm = re.search(r"\]\s*(\d+)\s*$", l)
        cnt = int(cntm.group(1)) if cntm else 1
        if 'mat:"bstar"' in l:
            rng = re.search(r"#bs tmp matches (\S+)", l).group(1)
            bch = chance_from_range(rng); bcnt = cnt
        elif 'mat:"star"' in l and "#bs" not in l and "#st" not in l:
            stars += cnt
    myth = {}
    for l in open(f"{F}/drop/u_{boss}.mcfunction"):
        if "run give" in l and "cls matches" in l:
            cls = int(re.search(r"cls matches (\d)", l).group(1))
            nm = re.search(r'"text":"([^"]+)"', l).group(1)
            myth[cls] = re.sub(r"\s*\[Легендарное\]$", "", nm)
    gear = None
    gm = re.search(r"(?:matches \.\.(\d+) )?run function eivar:drop/t(\d)", dead)
    if gm: gear = (int(gm.group(2)), int(gm.group(1)) if gm.group(1) else 100)
    phases = None
    if boss == "baroness":
        p2 = re.search(r"attack_damage base set ([\d.]+)", open(f"{F}/boss/baroness/phase2.mcfunction").read()).group(1)
        rg = re.search(r"attack_damage base set ([\d.]+)", open(f"{F}/boss/baroness/rage.mcfunction").read()).group(1)
        phases = (p2, rg)
    return {"id": boss, "name": name, "lvl": lvl, "hp": hp, "dmg": dmg, "armor": armor,
            "tough": tough, "xp": xp, "money": money, "firsts": firsts, "stars": stars,
            "bch": bch, "bcnt": bcnt, "myth": myth, "gear": gear, "phases": phases}

BOSSES = []
for d in sorted(glob.glob(f"{F}/boss/*")):
    b = os.path.basename(d)
    if os.path.exists(f"{d}/spawn.mcfunction") and os.path.exists(f"{d}/dead.mcfunction"):
        BOSSES.append(parse_boss(b))
BOSSES.sort(key=lambda r: (r["lvl"], r["name"]))
print(f"bosses: {len(BOSSES)}")

# ---------------------------------------------------------------- data: elites
make = open(f"{F}/elite/make.mcfunction").read()
dead_e = open(f"{F}/elite/dead.mcfunction").read()
EL = {
    "hp_mult": 1 + float(re.search(r"max_health modifier add eivar:elite ([\d.]+)", make).group(1)),
    "dmg_early": 1 + float(re.search(r"\[tag=early\] run attribute @s minecraft:attack_damage modifier add eivar:elite ([\d.]+)", make).group(1)),
    "dmg_late": 1 + float(re.search(r"unless entity @s\[tag=early\] run attribute @s minecraft:attack_damage modifier add eivar:elite ([\d.]+)", make).group(1)),
    "armor_add": float(re.search(r"armor modifier add eivar:elite ([\d.]+)", make).group(1)),
    "money": int(re.search(r"add @s money (\d+)", dead_e).group(1)),
    "star": int(re.search(r"#st tmp matches \.\.(\d+)", dead_e).group(1)),
    "xp_mul": int(re.search(r"#x tmp \*= #(\d+) tmp", dead_e).group(1)),
    "xp_add": int(re.search(r"#x tmp add #x tmp (\d+)", dead_e).group(1)) if re.search(r"#x tmp add #x tmp (\d+)", dead_e) else int(re.search(r"add #x tmp (\d+)", dead_e).group(1)),
}
print("elite:", EL)

# ---------------------------------------------------------------- data: gear cards
def gear_items(tier):
    items = {}
    for l in open(f"{F}/drop/t{tier}.mcfunction"):
        if "run give" not in l: continue
        if "rar:0,mk:0," not in l and "custom_data={armor:" not in l: continue
        slot = int(re.search(r"#d tmp matches (\d+)", l).group(1))
        item = l.split(" run give @s ", 1)[1].strip()
        item = re.sub(r"\s+\d+\s*$", "", item)
        items.setdefault(slot, item)
    assert len(items) == 21, (tier, len(items))
    return [items[k] for k in sorted(items)]

def gear_card(item):
    assert "custom_data={" in item and "lore=[" in item, item[:120]
    item = item.replace("custom_data={", "custom_data={gui:1b,", 1)
    if "max_stack_size" not in item:
        i = item.index("[")
        item = item[:i + 1] + "max_stack_size=1," + item[i + 1:]
    li = item.index("lore=[") + len("lore=[")
    j = li + 1
    assert item[li] == "'", item[li-20:li+20]
    while item[j] != "'": j += 1
    chance = "'" + jtext("Шанс: 1 из 21 при выпадении вещи", "gold") + "'"
    return item[:li] + chance + item[j + 1:]

# ---------------------------------------------------------------- item builders
def jtext(text, color="white", bold=False):
    assert "'" not in text, text
    return '{"text":' + json.dumps(text, ensure_ascii=False) + ',"color":"' + color + '","italic":false' + (',"bold":true' if bold else "") + '}'

def lore_of(lines):
    return "[" + ",".join("'" + jtext(t, c, b) + "'" for (t, c, b) in lines) + "]"

def card(base, name, lore_lines, act=None):
    cd = "{" + (f"act:{act}," if act else "") + "gui:1b}"
    return (f"{base}[custom_name='{jtext(name, 'white', True)}',custom_data={cd},max_stack_size=1,"
            f"lore={lore_of(lore_lines)}]")

FILLER = ("minecraft:black_stained_glass_pane[custom_name='{\"text\":\" \",\"color\":\"white\",\"italic\":false,\"bold\":true}',"
          "custom_data={gui:1b},max_stack_size=1,lore=['{\"text\":\" \",\"color\":\"gray\",\"italic\":false}']]")

def arrow(label, act):
    return card("minecraft:arrow", label, [("Нажми, чтобы открыть", "gray", False)], act=act)

def page(slots):
    lines = []
    for s in range(27):
        lines.append(f"item replace entity @s container.{s} with {slots.get(s, FILLER)}")
    return "\n".join(lines) + "\n"

def cnt_str(cnt):
    if cnt is None: return ""
    if isinstance(cnt, dict):
        lo, hi = cnt.get("min", 1), cnt.get("max", 1)
        return f" ×{lo}–{hi}" if lo != hi else (f" ×{lo}" if lo > 1 else "")
    return f" ×{cnt}" if cnt > 1 else ""

def mob_lore(m, elite=False):
    hpv, dmgv, armv = m["hp"], m["dmg"], m["armor"]
    if elite:
        mult = EL["dmg_early"] if m["early"] else EL["dmg_late"]
        hpv = num(float(hpv) * EL["hp_mult"]); dmgv = num(round(float(dmgv) * mult, 1))
        armv = num(float(armv) + EL["armor_add"])
    L = []
    if elite: L.append(("✦ ЭЛИТКА", "light_purple", True))
    L.append((f"❤ HP: {num(hpv)}", "red", False))
    L.append((f"⚔ Урон: {num(dmgv)}", "gold", False))
    L.append((f"⛨ Броня: {num(armv)}", "aqua", False))
    if elite:
        L += [(f"Опыт: ур.×{EL['xp_mul']}+{EL['xp_add']} · Монеты: {EL['money']}", "green", False),
              ("Вещь по уровню игрока: 100%", "white", False),
              (f"Звезда заточки: {EL['star']}%", "white", False),
              ("+ обычный дроп моба ниже", "gray", False)]
    L.append(("Дроп:", "yellow", True))
    for (nm, ch, cnt) in (m["kill"]["loot"] if not elite else m["kill"]["loot"]):
        L.append((f"• {nm}: {pct(ch)}%{cnt_str(cnt)}", "white", False))
    if not elite:
        k = m["kill"]
        if k["star"]: L.append((f"• Звезда заточки: {k['star']}%", "white", False))
        if k["gear"]: L.append((f"• Вещь комплекта Т{k['gear'][0]}: {k['gear'][1]}%", "white", False))
        L.append((f"Опыт: {k['xp']} · Монеты: {k['money']}", "green", False))
    return L

def boss_lore(b):
    L = [(f"❤ HP: {num(b['hp'])}", "red", False),
         (f"⚔ Урон: {num(b['dmg'])}", "gold", False)]
    if b["phases"]:
        L.append((f"⚔ Фазы: {num(b['phases'][0])} / {num(b['phases'][1])}", "gold", False))
    arm = f"⛨ Броня: {num(b['armor'])}"
    if float(b["tough"]) > 0: arm += f" · Прочность: {num(b['tough'])}"
    L.append((arm, "aqua", False))
    L.append((f"Опыт: {b['xp']} · Монеты: {b['money']}", "green", False))
    if len(b["firsts"]) > 0: L.append((f"Осколок: «{b['firsts'][0]}» (1-й раз)", "white", False))
    if len(b["firsts"]) > 1: L.append((f"Реликвия: «{b['firsts'][1]}» (1-й раз)", "white", False))
    L.append((f"Звёзды заточки: {b['stars']} шт", "white", False))
    if b["bch"] is not None:
        s = f"Благословенная звезда: {b['bch']}%"
        if b["bcnt"] > 1: s += f" ×{b['bcnt']}"
        L.append((s, "white", False))
    if b["myth"]:
        L.append(("Мифик по классу (1-й раз всегда, потом 25%):", "yellow", True))
        for cls, lab in ((1, "Воин"), (2, "Лучник"), (3, "Маг")):
            if cls in b["myth"]: L.append((f" {lab}: {b['myth'][cls]}", "white", False))
    if b["gear"]:
        L.append((f"Вещь комплекта Т{b['gear'][0]}: {b['gear'][1]}%", "white", False))
    return L

# ---------------------------------------------------------------- pages
pages = {}

# p0 index
p0 = {}
p0[10] = card("minecraft:zombie_spawn_egg", "Мобы", [("HP, урон, броня и дроп каждого моба", "gray", False), ("Нажми, чтобы открыть", "gray", False)], act=901)
p0[12] = card("minecraft:wither_skeleton_skull", "Боссы", [("Характеристики и награды боссов", "gray", False), ("Нажми, чтобы открыть", "gray", False)], act=902)
p0[14] = card("minecraft:nether_star", "Элитки", [("5% мобов рождаются элитными", "gray", False), ("Нажми, чтобы открыть", "gray", False)], act=903)
p0[13] = card("minecraft:paper", "Справка", [
    ("Редкость оружия (множитель урона):", "yellow", True),
    ("Обычная ×1.0 · Редкая ×1.1", "white", False),
    ("Эпическая ×1.2 · Легендарная ×1.3", "white", False),
    ("Метки — только на обычной,", "white", False),
    ("редкой и эпической редкости", "white", False),
    ("Звезда: сундуки 25% · мобы · элитки · боссы", "white", False),
    ("Благословенная звезда — с боссов,", "white", False),
    ("шанс указан на странице босса", "white", False),
])
for i in range(5):
    p0[19 + i] = card("minecraft:leather_chestplate", f"Вещи комплекта Т{i+1}",
                      [("Все предметы и их характеристики", "gray", False), ("Нажми, чтобы открыть", "gray", False)], act=904 + i)
pages[0] = p0

# p1/p9 mobs
def mob_card(m, elite=False):
    return card(f"minecraft:{m['etype']}_spawn_egg", m["name"], mob_lore(m, elite))
first, rest = MOBS[:24], MOBS[24:]
p1 = {i: mob_card(m) for i, m in enumerate(first)}
p1[25] = arrow("◀ Назад", 900)
if rest:
    p1[26] = arrow("▶ Далее: мобы 2", 909)
    p9 = {i: mob_card(m) for i, m in enumerate(rest)}
    p9[25] = arrow("◀ Назад", 900)
    p9[26] = arrow("▶ Боссы", 902)
    pages[9] = p9
pages[1] = p1

# p2 bosses
p2 = {i: card("minecraft:paper", b["name"], boss_lore(b)) for i, b in enumerate(BOSSES)}
assert len(BOSSES) <= 25
p2[25] = arrow("◀ Назад", 900)
p2[26] = arrow("▶ Элитки", 903)
pages[2] = p2

# p3 elites
p3 = {}
byname = {m["name"]: m for m in MOBS}
for i, nm in enumerate(["Дикий кабанчик [1]", "Костяной стрелок [13]", "Рыцарь бездны [28]"]):
    p3[i] = mob_card(byname[nm], elite=True)
p3[13] = card("minecraft:nether_star", "Элитки", [
    ("5% обычных мобов рождаются элитными", "white", False),
    (f"HP ×{num(EL['hp_mult'])} · Урон ×{num(EL['dmg_early'])} / ×{num(EL['dmg_late'])}", "white", False),
    (f"Броня +{num(EL['armor_add'])}", "white", False),
    (f"Опыт: ур.×{EL['xp_mul']}+{EL['xp_add']} · Монеты: {EL['money']}", "green", False),
    ("Вещь по уровню игрока: 100%", "white", False),
    ("  (может выпасть эпическая)", "gray", False),
    (f"Звезда заточки: {EL['star']}%", "white", False),
    ("+ обычный дроп моба", "gray", False),
])
p3[25] = arrow("◀ Назад", 900)
pages[3] = p3

# p4-p8 gear
for t in range(1, 6):
    pg = {i: gear_card(it) for i, it in enumerate(gear_items(t))}
    pg[25] = arrow("◀ Назад", 900)
    if t < 5: pg[26] = arrow(f"▶ Т{t + 1}", 904 + t)
    pages[3 + t] = pg

for idx, slots in pages.items():
    open(f"{F}/dg/p{idx}.mcfunction", "w").write(page(slots))
print("pages written:", sorted(pages))

# draw_drops dispatch (gtab 0..9)
lines = [f"execute if score @s gtab matches {i} run function eivar:dg/p{i}" for i in range(10)]
open(f"{F}/gui/draw_drops.mcfunction", "w").write("\n".join(lines) + "\n")

# gui/a/909 (mobs page 2)
open(f"{F}/gui/a/909.mcfunction", "w").write(
    "clear @s *[custom_data~{gui:1b}]\n"
    "execute as @e[type=chest_minecart,tag=g_drops,distance=..8,limit=1] run scoreboard players set @s gtab 9\n"
    "execute as @e[type=chest_minecart,tag=g_drops,distance=..8,limit=1] run function eivar:gui/draw\n")

# click lines for act:909 before final clear (skipped if already inserted)
if "act:909" in open(f"{F}/gui/click.mcfunction").read():
    print("plumbing already present, click untouched")
    clk = None
else:
    clk = open(f"{F}/gui/click.mcfunction").read().splitlines()
    ci = [i for i, l in enumerate(clk) if l.startswith("clear @s *[custom_data~{gui:1b}]")]
    assert len(ci) == 1, ci
    block = [f"execute if items entity @s {slot} *[custom_data~{{act:909}}] run return run function eivar:gui/a/909"
             for slot in ("player.cursor", "container.*", "armor.*", "weapon.offhand")]
    clk[ci[0]:ci[0]] = block
    open(f"{F}/gui/click.mcfunction", "w").write("\n".join(clk) + "\n")
print("plumbing done: dg/p9, draw gtab9, gui/a/909, click act:909")
print("sample boar:", [m for m in MOBS if m["tag"] == "m_boar"][0])
print("sample baroness:", [b for b in BOSSES if b["id"] == "baroness"][0])
