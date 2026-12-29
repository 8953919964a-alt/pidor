"""Content tables + balance model for the second realm.

The balance is built as a *continuation* of the existing "Осколки Эйвара 6"
datapack, using the numbers I measured in world 6:

  * levels 1..30, need curve 533, 1245, 1350 ... 88051 (xp to next level)
  * max_health base = 20 + (level - 1)   (49 at level 30)
  * damage +3% per level
  * mana: mmax +4 per level (100 at start)
  * mob hp 14..704, custom bosses 194..792 hp
  * weapon ranks require levels 1..29

Realm 2 therefore starts where world 6 stops (level 30, boss hp ~800) and
extrapolates the same curves up to level 100 (boss hp ~34 000), so the numbers
keep climbing instead of resetting.
"""
from __future__ import annotations

import math

# --------------------------------------------------------------------------
# level curve: xp needed to reach the next level
# need[1] = 533 ... need[30] = 88051 are the values shipped in world 6.
LEGACY_NEED = {
    1: 533, 2: 1245, 3: 1350, 4: 1463, 5: 1585, 6: 1716, 7: 1858, 8: 2012,
    9: 2780, 10: 3007, 11: 3253, 12: 3642, 13: 5462, 14: 5904, 15: 6381,
    16: 6897, 17: 9528, 18: 10295, 19: 11557, 20: 13166, 21: 18272,
    22: 20003, 23: 25797, 24: 27865, 25: 36089, 26: 41730, 27: 50783,
    28: 61483, 29: 72371, 30: 88051,
}

# growth of the curve per level band (keeps the old ~x1.2 early, flattens
# towards 100 so the last levels stay reachable inside one season)
GROWTH = [
    (31, 40, 1.200),
    (41, 50, 1.140),
    (51, 60, 1.110),
    (61, 70, 1.090),
    (71, 80, 1.070),
    (81, 90, 1.055),
    (91, 100, 1.045),
]


def build_need_table(max_level: int = 100) -> dict[int, int]:
    need = dict(LEGACY_NEED)
    for lo, hi, g in GROWTH:
        for lvl in range(lo, hi + 1):
            prev = need[lvl - 1]
            need[lvl] = min(int(round(prev * g)), 2_000_000_000)
    return {k: v for k, v in need.items() if k <= max_level}


NEED = build_need_table()

# --------------------------------------------------------------------------
# regions: the realm is a 3000x3000 disc split into five distance bands
REGIONS = [
    {
        "id": 1, "name": "Пепельные Пустоши", "short": "Пепел",
        "lvl": (30, 44), "radius": (0, 300), "packs": "r2_tier1",
        "adj": ["пепельный", "выжженный", "тлеющий", "серый", "костяной",
                "угрюмый", "шлаковый", "сухой", "ржавый", "полый",
                "закопчённый", "пещерный"],
        "noun": ["скиталец", "грызун", "падальщик", "страж", "бродяга",
                 "пёс", "костогрыз", "шаман", "налётчик", "скелет",
                 "сторож", "трупоед"],
        "boss_adj": ["Пепельный", "Тлеющий", "Шлаковый", "Костяной",
                     "Выжженный", "Полый"],
        "boss_noun": ["Палач", "Куратор", "Хранитель Пепла", "Иерарх",
                      "Дозорный", "Мясник"],
        "items": ["minecraft:bone", "minecraft:coal", "minecraft:rotten_flesh",
                  "minecraft:string", "minecraft:leather", "minecraft:wheat"],
        "places": ["Пепельный Колодец", "Выжженная Застава", "Костяное Поле",
                   "Шлаковый Разлом", "Пустой Алтарь", "Тлеющий Мост"],
        "mobs": [  # vanilla base types living in the band
            "minecraft:husk", "minecraft:skeleton", "minecraft:zombie",
            "minecraft:spider", "minecraft:cave_spider", "minecraft:bogged",
        ],
    },
    {
        "id": 2, "name": "Сумеречный Лес", "short": "Сумерки",
        "lvl": (44, 58), "radius": (300, 600), "packs": "r2_tier2",
        "adj": ["сумеречный", "тенистый", "мшистый", "кривой", "дубовый",
                "гнилой", "волчий", "ночной", "смолистый", "лисий",
                "туманный", "корневой"],
        "noun": ["охотник", "волк", "дух", "стражник", "леший", "ворон",
                 "грибник", "паук", "дровосек", "скиталец", "тенек", "ёж"],
        "boss_adj": ["Сумеречный", "Мшистый", "Смолистый", "Волчий",
                     "Туманный", "Корневой"],
        "boss_noun": ["Владыка Чащи", "Прядильщик", "Мать Стаи", "Древень",
                      "Ловчий", "Шёпот"],
        "items": ["minecraft:oak_log", "minecraft:spider_eye",
                  "minecraft:gunpowder", "minecraft:iron_ingot",
                  "minecraft:glow_berries", "minecraft:honeycomb"],
        "places": ["Логово Стаи", "Мшистый Круг", "Гнилой Мост", "Дубовый Трон",
                   "Туманная Гряда", "Смоляная Яма"],
        "mobs": ["minecraft:skeleton", "minecraft:spider", "minecraft:witch",
                 "minecraft:pillager", "minecraft:vindicator", "minecraft:vex"],
    },
    {
        "id": 3, "name": "Кристальные Пики", "short": "Пики",
        "lvl": (58, 72), "radius": (600, 900), "packs": "r2_tier3",
        "adj": ["кристальный", "ледяной", "кварцевый", "сияющий", "острый",
                "ветряной", "высотный", "звонкий", "снежный", "гранёный",
                "морозный", "скальный"],
        "noun": ["страж", "призрак", "стрелок", "элементаль", "звонник",
                 "снеговик", "кристалл", "сокол", "легионер", "пик", "инквизитор", "вихрь"],
        "boss_adj": ["Кристальный", "Ледяной", "Кварцевый", "Сияющий",
                     "Морозный", "Гранёный"],
        "boss_noun": ["Титан", "Хранитель Вершины", "Ревун", "Архонт",
                      "Голос Мороза", "Стражник Пиков"],
        "items": ["minecraft:gold_ingot", "minecraft:diamond",
                  "minecraft:amethyst_shard", "minecraft:quartz",
                  "minecraft:redstone", "minecraft:lapis_lazuli"],
        "places": ["Стеклянный Перевал", "Пик Эха", "Кварцевая Шахта",
                   "Ледяная Лестница", "Сияющий Алтарь", "Гнездо Ветров"],
        "mobs": ["minecraft:stray", "minecraft:phantom", "minecraft:vex",
                 "minecraft:vindicator", "minecraft:skeleton", "minecraft:breeze"],
    },
    {
        "id": 4, "name": "Затонувшие Чертоги", "short": "Чертоги",
        "lvl": (72, 86), "radius": (900, 1200), "packs": "r2_tier4",
        "adj": ["затонувший", "коралловый", "глубинный", "соляной", "тинистый",
                "приливный", "холодный", "зелёный", "раковинный", "мокрый",
                "глухой", "призрачный"],
        "noun": ["утопленник", "страж", "жрец", "ныряльщик", "моллюск",
                 "сирена", "левиафан", "скелет", "собиратель", "прилив", "утопленница", "щупальце"],
        "boss_adj": ["Затонувший", "Коралловый", "Глубинный", "Соляной",
                     "Приливный", "Раковинный"],
        "boss_noun": ["Владыка Глубин", "Хор Сирен", "Левиафан", "Жрец Прилива",
                      "Страж Чертогов", "Молчащий"],
        "items": ["minecraft:prismarine_shard", "minecraft:nautilus_shell",
                  "minecraft:ink_sac", "minecraft:emerald",
                  "minecraft:copper_ingot", "minecraft:kelp"],
        "places": ["Затонувший Двор", "Коралловый Трон", "Соляная Яма",
                   "Приливная Башня", "Раковинный Храм", "Глубинный Колодец"],
        "mobs": ["minecraft:drowned", "minecraft:guardian", "minecraft:witch",
                 "minecraft:wither_skeleton", "minecraft:phantom", "minecraft:evoker"],
    },
    {
        "id": 5, "name": "Бездна Эйвара", "short": "Бездна",
        "lvl": (86, 100), "radius": (1200, 1500), "packs": "r2_tier5",
        "adj": ["бездонный", "багровый", "пустотный", "эйдорический", "проклятый",
                "звёздный", "чёрный", "немой", "искажённый", "эхо-",
                "тёмный", "забытый"],
        "noun": ["вестник", "тиран", "жнец", "глашатай", "страж Бездны",
                 "уста", "осколок", "эхо", "владыка", "прислужник", "лик", "разлом"],
        "boss_adj": ["Бездонный", "Багровый", "Пустотный", "Эйдорический",
                     "Проклятый", "Звёздный"],
        "boss_noun": ["Голос Бездны", "Тиран", "Жнец Осколков", "Последний Владыка",
                      "Немой Судья", "Эхо Эйвара"],
        "items": ["minecraft:blaze_rod", "minecraft:ender_pearl",
                  "minecraft:ghast_tear", "minecraft:echo_shard",
                  "minecraft:ancient_debris", "minecraft:netherite_scrap"],
        "places": ["Разлом Бездны", "Трон Эйвара", "Немая Часовня",
                   "Звёздный Провал", "Искажённый Двор", "Последний Осколок"],
        "mobs": ["minecraft:wither_skeleton", "minecraft:piglin_brute",
                 "minecraft:hoglin", "minecraft:enderman", "minecraft:ravager",
                 "minecraft:evoker"],
    },
]

# --------------------------------------------------------------------------
# mob balance.  index m = 0..29 inside a region
MOB_HP_BASE = 420.0      # region 1, first mob (world 6 tops out at 704)
MOB_HP_REGION = 1.55     # hp multiplier per region
MOB_HP_RANK = 0.080      # hp growth per mob index inside the region
MOB_DMG_BASE = 18.0
MOB_DMG_REGION = 1.42
MOB_DMG_RANK = 0.050
MOB_SPEED = (0.225, 0.310)

# boss balance
BOSS_HP_MULT = (11.0, 19.0)   # x average region mob hp
BOSS_DMG_MULT = (1.7, 2.4)    # x average region mob damage

ABILITY_KINDS = [
    "cleave", "shockwave", "arrow_rain", "flame_burst", "frost_nova",
    "void_grasp", "summon", "drain", "dash", "warcry", "meteor", "curse",
]


def region_of_mob(mob_id: int) -> int:
    return (mob_id - 1) // 30 + 1


def mob_stats(mob_id: int) -> dict:
    r = region_of_mob(mob_id)
    m = (mob_id - 1) % 30
    hp = MOB_HP_BASE * (MOB_HP_REGION ** (r - 1)) * (1 + MOB_HP_RANK * m)
    dmg = MOB_DMG_BASE * (MOB_DMG_REGION ** (r - 1)) * (1 + MOB_DMG_RANK * m)
    return {
        "hp": int(round(hp)),
        "dmg": round(dmg, 1),
        "speed": round(MOB_SPEED[0] + (MOB_SPEED[1] - MOB_SPEED[0]) * (m / 29), 3),
        "region": r,
        "rank": m,
        "xp_pct": round(0.30 + 0.95 * (m / 29), 3),  # % of the level need
        "money": 4 + r * 5 + m,
    }


def boss_stats(boss_id: int) -> dict:
    r = (boss_id - 1) // 18 + 1
    b = (boss_id - 1) % 18
    avg_hp = MOB_HP_BASE * (MOB_HP_REGION ** (r - 1)) * 1.8
    avg_dmg = MOB_DMG_BASE * (MOB_DMG_REGION ** (r - 1)) * 1.5
    t = b / 17
    hp = avg_hp * (BOSS_HP_MULT[0] + (BOSS_HP_MULT[1] - BOSS_HP_MULT[0]) * t)
    dmg = avg_dmg * (BOSS_DMG_MULT[0] + (BOSS_DMG_MULT[1] - BOSS_DMG_MULT[0]) * t)
    return {
        "hp": int(round(hp)),
        "dmg": round(dmg, 1),
        "region": r,
        "rank": b,
        "levels": 3,              # phases
        "abilities": [ABILITY_KINDS[(b * 3 + i) % len(ABILITY_KINDS)]
                      for i in range(3 + (1 if b % 5 == 4 else 0))],
        "xp_pct": 14 + (b // 6) * 4,   # % of the level need
        "money": 120 + r * 90 + b * 15,
    }


# --------------------------------------------------------------------------
# fixed boss arenas: deterministic sky platforms inside each region band so a
# boss can always be found at a known (x, z) instead of hunting for a structure
ARENA_Y = 200


def boss_arena(boss_id: int) -> dict:
    region = (boss_id - 1) // 18 + 1
    idx = (boss_id - 1) % 18
    lo, hi = REGIONS[region - 1]["radius"]
    ring = 0 if idx < 9 else 1
    pos_in_ring = idx % 9
    radius = lo + (0.35 if ring == 0 else 0.75) * (hi - lo)
    angle = math.radians(pos_in_ring * 40 + 13 * region + (20 if ring else 0))
    return {
        "x": int(round(math.cos(angle) * radius)),
        "z": int(round(math.sin(angle) * radius)),
        "y": ARENA_Y,
        "radius": int(round(radius)),
    }


LEGACY_BOSSES = {
    # bosses that already exist in world 6 -> reused as realm 2 veterans
    "Хозяин Топи": 1, "Прядильщица Морра": 1, "Стужная Сельга": 1,
    "Костяной Пастырь": 2, "Зеркальный Рыцарь": 2, "Каменный Дозорный": 2,
    "Капитан Солёный Клык": 3, "Чумной Алхимик": 3, "Забытый Король Эйвар": 4,
    "Соломенный Король": 4, "Атаман Грач": 2, "Громовой Жрец": 3,
    "Шаман Костров": 1, "Пепельный Тиран": 5, "Аркх, Голос Бездны": 5,
    "Лунная Волчица Рэна": 2, "Королевский Палач": 3,
}

QUEST_KINDS = ("boss", "kill", "collect", "explore")

# reward = % of the player's current level need (auto-scaling, see BALANCE.md)
QUEST_REWARD_PCT = {
    "boss": 26.0,
    "kill": 10.5,
    "collect": 3.5,
    "explore": 3.5,
}
QUEST_MONEY = {"boss": 260, "kill": 90, "collect": 60, "explore": 70}


# --------------------------------------------------------------------------
# deterministic content generation
def _uniq(pool_a, pool_b, count, salt=0):
    out, seen = [], set()
    for a in pool_a:
        for b in pool_b:
            key = (a, b)
            if key in seen:
                continue
            seen.add(key)
            out.append(f"{a} {b}")
            if len(out) >= count:
                return out
    # fall back to numbered names if the pools are too small
    for i in range(len(out), count):
        out.append(f"{pool_a[i % len(pool_a)]} {pool_b[i % len(pool_b)]} №{i + 1}")
    return out


def build_mobs() -> list[dict]:
    mobs = []
    for region in REGIONS:
        names = _uniq(region["adj"], region["noun"], 30)
        for i, name in enumerate(names):
            mob_id = (region["id"] - 1) * 30 + i + 1
            st = mob_stats(mob_id)
            base = region["mobs"][i % len(region["mobs"])]
            lvl_lo, lvl_hi = region["lvl"]
            mobs.append({
                "id": mob_id,
                "name": name.capitalize(),
                "base": base,
                "region": region["id"],
                "lvl": lvl_lo + int((lvl_hi - lvl_lo) * (i / 29)),
                "elite": i % 10 == 9,
                **st,
            })
    return mobs


def build_bosses() -> list[dict]:
    bosses = []
    legacy_by_region: dict[int, list[str]] = {}
    for name, region in LEGACY_BOSSES.items():
        legacy_by_region.setdefault(region, []).append(name)

    for region in REGIONS:
        names = list(legacy_by_region.get(region["id"], []))
        gen = _uniq(region["boss_adj"], region["boss_noun"], 18)
        for n in gen:
            if len(names) >= 18:
                break
            if n not in names:
                names.append(n)
        names = names[:18]
        for i, name in enumerate(names):
            boss_id = (region["id"] - 1) * 18 + i + 1
            st = boss_stats(boss_id)
            lvl_lo, lvl_hi = region["lvl"]
            bosses.append({
                "id": boss_id,
                "name": name,
                "region": region["id"],
                "lvl": lvl_lo + int((lvl_hi - lvl_lo) * (i / 17)),
                "arena": f"r{region['id']}_arena",
                "coords": None,
                "legacy": name in LEGACY_BOSSES,
                **st,
            })
    return bosses


def build_quests(mobs: list[dict], bosses: list[dict]) -> list[dict]:
    quests: list[dict] = []
    qid = 0
    for region in REGIONS:
        rid = region["id"]
        r_mobs = [m for m in mobs if m["region"] == rid]
        r_bosses = [b for b in bosses if b["region"] == rid]
        lvl_lo, lvl_hi = region["lvl"]
        span = lvl_hi - lvl_lo

        def lvl_at(idx: int, total: int) -> int:
            return lvl_lo + int(span * (idx / max(total - 1, 1)))

        # 18 boss hunts
        for i, boss in enumerate(r_bosses):
            qid += 1
            quests.append({
                "id": qid, "region": rid, "kind": "boss",
                "lvl": max(lvl_at(i, 18), boss["lvl"] - 2),
                "name": f"Охота: {boss['name']}",
                "text": f"Найди и убей {boss['name']} в арене региона «{region['name']}».",
                "boss": boss["id"], "mob": None, "count": 0,
                "item": None, "place": None,
                "xp_pct": QUEST_REWARD_PCT["boss"],
                "money": QUEST_MONEY["boss"] + rid * 40,
            })
        # 30 kill contracts
        for i in range(30):
            qid += 1
            mob = r_mobs[(i * 7) % 30]
            count = 8 + i * 2
            quests.append({
                "id": qid, "region": rid, "kind": "kill",
                "lvl": lvl_at(i, 30),
                "name": f"Зачистка: {mob['name']}",
                "text": f"Убей {count} существ вида «{mob['name']}» (ур. {mob['lvl']}).",
                "boss": None, "mob": mob["id"], "count": count,
                "base": mob["base"],
                "item": None, "place": None,
                "xp_pct": QUEST_REWARD_PCT["kill"] + (3.0 if i % 5 == 4 else 0),
                "money": QUEST_MONEY["kill"] + i * 4,
            })
        # 6 collect
        for i in range(6):
            qid += 1
            item = region["items"][i]
            count = 12 + i * 4
            quests.append({
                "id": qid, "region": rid, "kind": "collect",
                "lvl": lvl_at(i, 6),
                "name": f"Сбор: {item.split(':')[1].replace('_', ' ')}",
                "text": f"Принеси {count} × {item.split(':')[1].replace('_', ' ')}.",
                "boss": None, "mob": None, "count": count,
                "item": item, "place": None,
                "xp_pct": QUEST_REWARD_PCT["collect"],
                "money": QUEST_MONEY["collect"] + i * 10,
            })
        # 6 explore
        for i in range(6):
            qid += 1
            place = region["places"][i]
            quests.append({
                "id": qid, "region": rid, "kind": "explore",
                "lvl": lvl_at(i, 6),
                "name": f"Разведка: {place}",
                "text": f"Дойди до места «{place}» (радиус 40 блоков от метки).",
                "boss": None, "mob": None, "count": 0,
                "item": None, "place": place,
                "marker": f"#place{rid}_{i + 1}",
                "xp_pct": QUEST_REWARD_PCT["explore"],
                "money": QUEST_MONEY["explore"] + i * 8,
            })
    return quests


MOBS = build_mobs()
BOSSES = build_bosses()
for _b in BOSSES:
    _b["coords"] = boss_arena(_b["id"])
QUESTS = build_quests(MOBS, BOSSES)


if __name__ == "__main__":  # quick sanity dump
    print("levels:", len(NEED), "need31:", NEED[31], "need100:", NEED[100])
    print("total xp 30->100:", sum(NEED[l] for l in range(30, 100)))
    print("mobs:", len(MOBS), "bosses:", len(BOSSES), "quests:", len(QUESTS))
    for rid in range(1, 6):
        ms = [m for m in MOBS if m["region"] == rid]
        bs = [b for b in BOSSES if b["region"] == rid]
        print(f"R{rid}: mob hp {ms[0]['hp']}..{ms[-1]['hp']} dmg {ms[0]['dmg']}..{ms[-1]['dmg']}"
              f" | boss hp {bs[0]['hp']}..{bs[-1]['hp']} dmg {bs[0]['dmg']}..{bs[-1]['dmg']}")
