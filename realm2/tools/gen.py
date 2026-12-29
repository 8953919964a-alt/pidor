"""Generate the eivar2 "Realm II" datapack from the content tables.

Run:  python3 gen.py            -> writes ../datapack
Everything is deterministic: same tables in, same pack out.
"""
from __future__ import annotations

import json
import os
import shutil

import build
import content as C
import nbt

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "datapack"))
NS = "eivar2"
PACK_FORMAT = 61          # 1.21.4
DATA_VERSION = 4189

files: list[str] = []


# --------------------------------------------------------------------------- io
def emit(rel: str, text: str):
    path = os.path.join(OUT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(text if text.endswith("\n") else text + "\n")
    files.append(rel)


def emit_json(rel: str, obj):
    emit(rel, json.dumps(obj, ensure_ascii=False, indent=2))


def emit_fn(name: str, lines):
    """name is relative to data/eivar2/function, e.g. 'core/load'."""
    body = "\n".join(l for l in lines if l is not None)
    emit(f"data/{NS}/function/{name}.mcfunction", body)


def j(obj) -> str:
    """Compact JSON for use inside SNBT/text components."""
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def txt(*parts) -> str:
    return j(list(parts))


def T(text, color=None, bold=False, italic=False, extra=None) -> dict:
    d = {"text": text}
    if color:
        d["color"] = color
    if bold:
        d["bold"] = True
    if italic:
        d["italic"] = True
    if extra:
        d["extra"] = extra
    return d


# --------------------------------------------------------------------- dimension
def gen_world():
    emit_json(f"data/{NS}/dimension_type/realm2.json", {
        "ultrawarm": False, "natural": True, "piglin_safe": False,
        "respawn_anchor_works": False, "bed_works": True, "has_raids": False,
        "has_skylight": True, "has_ceiling": False, "coordinate_scale": 1.0,
        "ambient_light": 0.07, "logical_height": 384, "min_y": -64, "height": 384,
        "infiniburn": "#minecraft:infiniburn_overworld",
        "effects": "minecraft:overworld",
        "monster_spawn_light_level": 0, "monster_spawn_block_light_limit": 0,
    })
    emit_json(f"data/{NS}/dimension/realm2.json", {
        "type": f"{NS}:realm2",
        "generator": {
            "type": "minecraft:noise",
            "settings": "minecraft:overworld",
            "biome_source": {"type": "minecraft:multi_noise", "preset": "minecraft:overworld"},
        },
    })


# -------------------------------------------------------------------- structures
SETS = {
    "settlements": ["village", "town", "city", "capital", "camp"],
    "arenas": ["arena"],
    "ruins": ["ruins", "shrine"],
}


def gen_structures():
    templates = build.build_all()
    for name, tpl in templates.items():
        path = os.path.join(OUT, f"data/{NS}/structure/{name}.nbt")
        os.makedirs(os.path.dirname(path), exist_ok=True)
        nbt.write_file(path, tpl)
        files.append(f"data/{NS}/structure/{name}.nbt")

        emit_json(f"data/{NS}/worldgen/template_pool/{name}.json", {
            "fallback": "minecraft:empty",
            "elements": [{
                "weight": 1,
                "element": {
                    "element_type": "minecraft:single_pool_element",
                    "location": f"{NS}:{name}",
                    "processors": "minecraft:empty",
                    "projection": "rigid",
                },
            }],
        })
        emit_json(f"data/{NS}/worldgen/structure/{name}.json", {
            "type": "minecraft:jigsaw",
            "biomes": "#minecraft:is_overworld",
            "step": "surface_structures",
            "spawn_overrides": {},
            "start_pool": f"{NS}:{name}",
            "size": 1,
            "start_height": {"absolute": 0},
            "project_start_to_heightmap": "WORLD_SURFACE_WG",
            "max_distance_from_center": 96,
            "use_expansion_hack": False,
            "terrain_adaptation": "beard_thin",
        })

    placement = {
        "settlements": {"spacing": 13, "separation": 5, "salt": 20261229},
        "arenas": {"spacing": 34, "separation": 14, "salt": 771237},
        "ruins": {"spacing": 17, "separation": 7, "salt": 424242},
    }
    for set_name, archetypes in SETS.items():
        entries = []
        for region in range(1, 6):
            for arch in archetypes:
                entries.append({"structure": f"{NS}:r{region}_{arch}", "weight": 1})
        p = placement[set_name]
        emit_json(f"data/{NS}/worldgen/structure_set/{set_name}.json", {
            "structures": entries,
            "placement": {
                "type": "minecraft:random_spread",
                "spacing": p["spacing"],
                "separation": p["separation"],
                "salt": p["salt"],
                "spread_type": "linear",
            },
        })


# --------------------------------------------------------------------- loot
BASE_DROPS = {
    1: ["minecraft:bone", "minecraft:coal", "minecraft:rotten_flesh"],
    2: ["minecraft:oak_log", "minecraft:spider_eye", "minecraft:gunpowder"],
    3: ["minecraft:gold_ingot", "minecraft:amethyst_shard", "minecraft:quartz"],
    4: ["minecraft:prismarine_shard", "minecraft:nautilus_shell", "minecraft:emerald"],
    5: ["minecraft:blaze_rod", "minecraft:ender_pearl", "minecraft:echo_shard"],
}


def gen_loot():
    for region in range(1, 6):
        items = BASE_DROPS[region]
        pools = [{
            "rolls": {"min": 1, "max": 2},
            "entries": [{
                "type": "minecraft:item",
                "name": name,
                "functions": [{"function": "minecraft:set_count",
                               "count": {"min": 1, "max": 2 + region}}],
            } for name in items],
        }]
        emit_json(f"data/{NS}/loot_table/loot/r{region}.json", {
            "type": "minecraft:entity", "pools": pools,
        })
        # boss loot: two extra slots, one rare
        bpools = [{
            "rolls": 2,
            "entries": [{
                "type": "minecraft:item",
                "name": name,
                "functions": [{"function": "minecraft:set_count",
                               "count": {"min": 2, "max": 4 + region}}],
            } for name in items],
        }, {
            "rolls": 1,
            "entries": [{
                "type": "minecraft:item",
                "name": items[-1],
                "functions": [{"function": "minecraft:set_count",
                               "count": {"min": 3, "max": 6 + region}}],
            }],
        }]
        emit_json(f"data/{NS}/loot_table/loot/boss{region}.json", {
            "type": "minecraft:entity", "pools": bpools,
        })


# ------------------------------------------------------------------ constants
def gen_core():
    emit_json("pack.mcmeta", {"pack": {
        "pack_format": PACK_FORMAT,
        "description": "Осколки Эйвара: Реалм II — продолжение (ур. 30-100)",
    }})
    emit_json("data/minecraft/tags/function/load.json", {"values": [f"{NS}:core/load"]})
    emit_json("data/minecraft/tags/function/tick.json", {"values": [f"{NS}:core/tick"]})

    # constants live on fake players in r2c
    consts = [
        "scoreboard objectives add r2tmp dummy",
        "scoreboard objectives add r2c dummy",
        "scoreboard objectives add r2state dummy",
        "scoreboard objectives add r2clk dummy",
        "scoreboard objectives add r2kills minecraft.mob_kills",
        "scoreboard objectives add r2klast dummy",
        "scoreboard objectives add r2dmg dummy",
        "scoreboard objectives add r2ait dummy",
        "scoreboard objectives add r2use_book minecraft.used:minecraft.written_book",
        "scoreboard objectives add r2use_seal minecraft.used:minecraft.fire_charge",
        "scoreboard objectives add r2use_key minecraft.used:minecraft:snowball",
        "scoreboard objectives add r2seal dummy",
        "scoreboard objectives add r2lb dummy",
        "scoreboard objectives add r2ls dummy",
        "scoreboard objectives add r2lk dummy",
        "scoreboard players set #100 r2c 100",
        "scoreboard players set #10000 r2c 10000",
        "scoreboard players set #-1 r2c -1",
    ]
    # kill statistics per base type
    seen = set()
    for base in _all_bases():
        code = SHORT[base]
        if code in seen:
            continue
        seen.add(code)
        consts.append(
            f"scoreboard objectives add r2k_{code} minecraft.killed:{base}")
    for q in C.QUESTS:
        consts.append(f"scoreboard objectives add r2b{q['id']} dummy")
    for b in C.BOSSES:
        consts.append(f"scoreboard players set #b{b['id']} r2state 0")
    emit_fn("core/const", consts)

    # standalone safety: if the pack is loaded into a world without world 6,
    # create the shared objectives (in world 6 they already exist)
    emit_fn("core/compat", [
        "scoreboard objectives add lvl dummy",
        "scoreboard objectives add xp dummy",
        "scoreboard objectives add need dummy",
        "scoreboard objectives add money dummy",
        "scoreboard objectives add mana dummy",
        "scoreboard objectives add mmax dummy",
    ])

    load = ["function eivar2:core/compat", "function eivar2:core/const"]
    for b in C.BOSSES:
        name = txt(T(b["name"], "red"))
        load.append(f'bossbar add {NS}:b{b["id"]} {name}')
        load.append(f'bossbar set {NS}:b{b["id"]} color red')
        load.append(f'bossbar set {NS}:b{b["id"]} max {b["hp"]}')
        load.append(f'bossbar set {NS}:b{b["id"]} visible false')
    load += [
        'tellraw @a ["",{"text":"Осколки Эйвара: Реалм II загружен.","color":"gold"}]',
        'gamerule doMobSpawning false',
    ]
    emit_fn("core/load", load)

    emit_fn("core/tick", [
        "scoreboard players add #t r2clk 1",
        "execute if score #t r2clk matches 20.. run function eivar2:core/tick_sec",
        "execute if score #t r2clk matches 20.. run scoreboard players set #t r2clk 0",
        "execute if score #t r2clk matches 4|8|12|16 run function eivar2:core/tick_fast",
    ])

    emit_fn("core/tick_fast", [
        "execute in eivar2:realm2 as @a[tag=r2_in] run function eivar2:realm/zone",
        "execute in eivar2:realm2 as @a[tag=r2_in] run function eivar2:realm/border",
    ])

    emit_fn("core/tick_sec", [
        "execute in eivar2:realm2 as @a run function eivar2:realm/zone",
        "execute as @a[tag=r2_in] run function eivar2:realm/border",
        "execute as @a[tag=r2_in] run function eivar2:xp/kill_award",
        "execute as @a[tag=r2_in] run function eivar2:realm/items",
        "execute as @a run function eivar2:use/check",
        "execute as @a if score @s lvl matches 30..99 if score @s xp >= @s need run function eivar2:level/up",
        "execute in eivar2:realm2 as @a[tag=r2_in] run function eivar2:mob/spawner",
        "execute in eivar2:realm2 run function eivar2:boss/tick",
        "execute as @a[tag=r2_in] run function eivar2:quest/check_all",
        # страховка: ушёл в пустоту ниже мира — возвращаем в Хаб
        "execute in eivar2:realm2 as @a[tag=r2_in,y=..-56] at @s "
        "if block ~ ~-1 ~ minecraft:air run function eivar2:realm/hub_tp",
    ])


SHORT = {
    "minecraft:husk": "husk", "minecraft:skeleton": "skel",
    "minecraft:zombie": "zomb", "minecraft:spider": "spid",
    "minecraft:cave_spider": "cspi", "minecraft:bogged": "bogg",
    "minecraft:witch": "witc", "minecraft:pillager": "pill",
    "minecraft:vindicator": "vind", "minecraft:vex": "vex",
    "minecraft:stray": "stra", "minecraft:phantom": "phan",
    "minecraft:breeze": "bree", "minecraft:drowned": "drow",
    "minecraft:guardian": "guar", "minecraft:wither_skeleton": "wskel",
    "minecraft:evoker": "evok", "minecraft:piglin_brute": "pbrute",
    "minecraft:hoglin": "hoglin", "minecraft:enderman": "ender",
    "minecraft:ravager": "ravag",
}

BASE_MOBS = {
    1: ["minecraft:husk", "minecraft:skeleton", "minecraft:zombie",
        "minecraft:spider", "minecraft:cave_spider", "minecraft:bogged"],
    2: ["minecraft:skeleton", "minecraft:spider", "minecraft:witch",
        "minecraft:pillager", "minecraft:vindicator", "minecraft:vex"],
    3: ["minecraft:stray", "minecraft:phantom", "minecraft:vex",
        "minecraft:vindicator", "minecraft:skeleton", "minecraft:breeze"],
    4: ["minecraft:drowned", "minecraft:guardian", "minecraft:witch",
        "minecraft:wither_skeleton", "minecraft:phantom", "minecraft:evoker"],
    5: ["minecraft:wither_skeleton", "minecraft:piglin_brute",
        "minecraft:hoglin", "minecraft:enderman", "minecraft:ravager",
        "minecraft:evoker"],
}

BOSS_BASE = {
    1: ["minecraft:husk", "minecraft:skeleton", "minecraft:zombie",
        "minecraft:spider", "minecraft:bogged"],
    2: ["minecraft:vindicator", "minecraft:pillager", "minecraft:ravager",
        "minecraft:witch", "minecraft:vex"],
    3: ["minecraft:stray", "minecraft:phantom", "minecraft:vex",
        "minecraft:breeze", "minecraft:vindicator"],
    4: ["minecraft:drowned", "minecraft:guardian", "minecraft:wither_skeleton",
        "minecraft:evoker", "minecraft:phantom"],
    5: ["minecraft:piglin_brute", "minecraft:wither_skeleton",
        "minecraft:ravager", "minecraft:enderman", "minecraft:hoglin"],
}

GEAR = {
    1: ("minecraft:iron_sword", "minecraft:chainmail_helmet"),
    2: ("minecraft:iron_axe", "minecraft:iron_helmet"),
    3: ("minecraft:diamond_sword", "minecraft:iron_chestplate"),
    4: ("minecraft:diamond_axe", "minecraft:diamond_helmet"),
    5: ("minecraft:netherite_sword", "minecraft:netherite_helmet"),
}


def _all_bases():
    out = []
    for region in BASE_MOBS.values():
        out += region
    return out


# ------------------------------------------------------------------- realm core
def gen_realm():
    # хаб: маленький небесный остров в точке входа (строится, а не лежит в мире)
    hub = [
        "execute in eivar2:realm2 run fill -11 197 -11 11 197 11 "
        "minecraft:deepslate_tiles replace",
        "execute in eivar2:realm2 run fill -10 198 -10 10 198 10 "
        "minecraft:polished_deepslate replace",
        "execute in eivar2:realm2 run fill -10 198 -10 10 198 10 "
        "minecraft:polished_deepslate replace",
        "execute in eivar2:realm2 run fill -8 199 -8 8 199 8 minecraft:quartz_block replace",
        "execute in eivar2:realm2 run fill -7 199 -7 7 199 7 minecraft:quartz_bricks replace",
        "execute in eivar2:realm2 run fill -10 199 -10 -9 199 10 minecraft:polished_blackstone replace",
        "execute in eivar2:realm2 run fill 9 199 -10 10 199 10 minecraft:polished_blackstone replace",
        "execute in eivar2:realm2 run fill -10 199 -10 10 199 -9 minecraft:polished_blackstone replace",
        "execute in eivar2:realm2 run fill -10 199 9 10 199 10 minecraft:polished_blackstone replace",
        # парапет
        "execute in eivar2:realm2 run fill -10 200 -10 10 200 -10 "
        "minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill -10 200 10 10 200 10 "
        "minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill -10 200 -10 -10 200 10 "
        "minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill 10 200 -10 10 200 10 "
        "minecraft:polished_blackstone_brick_wall replace",
        # фонари по углам
        "execute in eivar2:realm2 run fill -9 200 -9 -9 202 -9 minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill 9 200 -9 9 202 -9 minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill -9 200 9 -9 202 9 minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run fill 9 200 9 9 202 9 minecraft:polished_blackstone_brick_wall replace",
        "execute in eivar2:realm2 run setblock -9 203 -9 minecraft:lantern",
        "execute in eivar2:realm2 run setblock 9 203 -9 minecraft:lantern",
        "execute in eivar2:realm2 run setblock -9 203 9 minecraft:lantern",
        "execute in eivar2:realm2 run setblock 9 203 9 minecraft:lantern",
        # алтарь-портал в центре
        "execute in eivar2:realm2 run fill -1 199 -1 1 199 1 minecraft:gilded_blackstone replace",
        "execute in eivar2:realm2 run fill 0 200 0 0 202 0 minecraft:amethyst_block replace",
        "execute in eivar2:realm2 run setblock 0 203 0 minecraft:amethyst_cluster",
        "execute in eivar2:realm2 run setblock 0 200 -2 minecraft:lodestone",
        # табличка
        "execute in eivar2:realm2 run summon minecraft:armor_stand 0 201 -2 "
        '{"Tags":["r2hub"],"Invisible":1b,"Marker":1b,"Glowing":1b,'
        '"CustomNameVisible":1b,"Invulnerable":1b,'
        '"CustomName":{"text":"Хаб Реалма II","color":"light_purple","bold":true}}',
        "execute in eivar2:realm2 run summon minecraft:armor_stand 0 200 -3 "
        '{"Tags":["r2hub"],"Invisible":1b,"Marker":1b,"CustomNameVisible":1b,'
        '"Invulnerable":1b,'
        '"CustomName":{"text":"/function eivar2:menu/bosses — атлас","color":"gray"}}',
    ]
    emit_fn("realm/hub", hub)

    emit_fn("realm/descend", [
        "execute in eivar2:realm2 run spreadplayers 0 0 12 70 under 320 false @s",
        "tag @s add r2_in",
        "execute in eivar2:realm2 run effect give @s minecraft:slow_falling 20 0 true",
        "tellraw @s " + '["",{"text":"Осколок опускает тебя в мир. ","color":"light_purple"},'
        '{"text":"[Атлас боссов]","color":"red","click_event":{"action":"run_command",'
        '"value":"function eivar2:menu/bosses"}}]',
    ])

    emit_fn("realm/hub_tp", [
        "execute in eivar2:realm2 run tp @s 0 201 3 180 0",
        "function eivar2:realm/hub",
        "execute in eivar2:realm2 run effect give @s minecraft:slow_falling 6 0 true",
        'tellraw @s ["",{"text":"Осколок Реалма подхватил тебя и вернул в Хаб.","color":"light_purple"}]',
    ])

    emit_fn("realm/hub_links", [
        "tellraw @s " + '["",{"text":"[ Спуститься в мир ] ","color":"green",'
        '"click_event":{"action":"run_command","value":"function eivar2:realm/descend"}},'
        '{"text":"[ Атлас боссов ]","color":"red","click_event":'
        '{"action":"run_command","value":"function eivar2:menu/bosses"}}]',
    ])

    emit_fn("realm/enter", [
        "execute in eivar2:realm2 run tp @s 0 201 3 180 0",
        "function eivar2:realm/hub",
        "tag @s add r2_in",
        "execute in eivar2:realm2 run effect give @s minecraft:slow_falling 10 0 true",
        'tellraw @s ["",{"text":"Ты входишь в Реалм II. Осколки Эйвара дрожат.","color":"light_purple"}]',
        "function eivar2:realm/give_book",
        "function eivar2:realm/key_item",
        "function eivar2:realm/hub_links",
    ])
    emit_fn("realm/leave", [
        "tag @s remove r2_in",
        "execute in minecraft:overworld run tp @s 0 100 136",
        'tellraw @s ["",{"text":"Ты возвращаешься в Эйвар.","color":"gray"}]',
        "function eivar2:realm/key_item",
    ])
    emit_fn("realm/give_book", [
        "execute unless items entity @s container minecraft:written_book "
        "run give @s minecraft:written_book[minecraft:written_book_content="
        '{title:"Задания Реалма",author:"Эйвар",pages:[\'{"text":"ПКМ — открыть меню заданий Реалма II."}\']}'
        ",minecraft:custom_data={r2book:1b}]",
    ])
    emit_fn("realm/items", [
        "execute if score @s lvl matches 30.. unless entity @s[tag=r2_key] run "
        "function eivar2:realm/give_key",
    ])
    emit_fn("realm/key_item", [
        "give @s minecraft:snowball[minecraft:custom_name="
        '\'{"text":"Осколок Реалма","color":"light_purple","italic":false}\''
        ",minecraft:custom_data={r2key:1b},minecraft:max_stack_size=1]",
    ])
    emit_fn("realm/give_key", [
        "tag @s add r2_key",
        "give @s minecraft:snowball[minecraft:custom_name="
        '\'{"text":"Осколок Реалма","color":"light_purple","italic":false}\''
        ",minecraft:custom_data={r2key:1b},minecraft:max_stack_size=1]",
        'tellraw @s ["",{"text":"Уровень 30 достигнут: у тебя появился Осколок Реалма (ПКМ — войти).","color":"light_purple"}]',
    ])
    emit_fn("realm/border", [
        "execute store result score #x r2tmp run data get entity @s Pos[0] 1",
        "execute store result score #z r2tmp run data get entity @s Pos[2] 1",
        "execute if score #x r2tmp matches ..-1 run scoreboard players operation #x r2tmp *= #-1 r2c",
        "execute if score #z r2tmp matches ..-1 run scoreboard players operation #z r2tmp *= #-1 r2c",
        "execute store result score #m r2tmp run scoreboard players get #x r2tmp",
        "execute if score #z r2tmp > #m r2tmp run scoreboard players operation #m r2tmp = #z r2tmp",
        "execute if score #m r2tmp matches 1501.. run tp @s 0 200 0",
        "execute if score #m r2tmp matches 1501.. run title @s actionbar "
        '{"text":"Граница Реалма — 3000×3000. Возврат в центр.","color":"red"}',
        "execute store result score #y r2tmp run data get entity @s Pos[1] 1",
        "execute if score #y r2tmp matches ..-50 run tp @s 0 200 0",
    ])
    emit_fn("realm/zone", [
        "execute store result score #x r2tmp run data get entity @s Pos[0] 1",
        "execute store result score #z r2tmp run data get entity @s Pos[2] 1",
        "execute if score #x r2tmp matches ..-1 run scoreboard players operation #x r2tmp *= #-1 r2c",
        "execute if score #z r2tmp matches ..-1 run scoreboard players operation #z r2tmp *= #-1 r2c",
        "execute store result score #m r2tmp run scoreboard players get #x r2tmp",
        "execute if score #z r2tmp > #m r2tmp run scoreboard players operation #m r2tmp = #z r2tmp",
        "tag @s remove r2_zone_1",
        "tag @s remove r2_zone_2",
        "tag @s remove r2_zone_3",
        "tag @s remove r2_zone_4",
        "tag @s remove r2_zone_5",
        "execute if score #m r2tmp matches ..300 run tag @s add r2_zone_1",
        "execute if score #m r2tmp matches 301..600 run tag @s add r2_zone_2",
        "execute if score #m r2tmp matches 601..900 run tag @s add r2_zone_3",
        "execute if score #m r2tmp matches 901..1200 run tag @s add r2_zone_4",
        "execute if score #m r2tmp matches 1201.. run tag @s add r2_zone_5",
    ])


# ------------------------------------------------------------------ xp / money
def gen_xp():
    emit_fn("xp/kill_award", [
        "scoreboard players operation #d r2tmp = @s r2kills",
        "execute unless entity @s[tag=r2_kinit] run scoreboard players operation @s r2klast = @s r2kills",
        "execute unless entity @s[tag=r2_kinit] run tag @s add r2_kinit",
        "scoreboard players operation #d r2tmp -= @s r2klast",
        "scoreboard players operation @s r2klast = @s r2kills",
        "execute if score #d r2tmp matches ..0 run return 0",
        "execute if score #d r2tmp matches 21.. run scoreboard players set #d r2tmp 20",
        "scoreboard players set #p r2tmp 40",
        "scoreboard players set #q r2tmp 6",
        "execute if entity @s[tag=r2_zone_2] run scoreboard players set #p r2tmp 55",
        "execute if entity @s[tag=r2_zone_2] run scoreboard players set #q r2tmp 12",
        "execute if entity @s[tag=r2_zone_3] run scoreboard players set #p r2tmp 70",
        "execute if entity @s[tag=r2_zone_3] run scoreboard players set #q r2tmp 20",
        "execute if entity @s[tag=r2_zone_4] run scoreboard players set #p r2tmp 85",
        "execute if entity @s[tag=r2_zone_4] run scoreboard players set #q r2tmp 30",
        "execute if entity @s[tag=r2_zone_5] run scoreboard players set #p r2tmp 110",
        "execute if entity @s[tag=r2_zone_5] run scoreboard players set #q r2tmp 45",
        "scoreboard players operation #a r2tmp = @s need",
        "scoreboard players operation #a r2tmp /= #100 r2c",
        "scoreboard players operation #a r2tmp *= #p r2tmp",
        "scoreboard players operation #a r2tmp /= #100 r2c",
        "scoreboard players operation #a r2tmp *= #d r2tmp",
        "scoreboard players operation @s xp += #a r2tmp",
        "scoreboard players operation #m r2tmp = #q r2tmp",
        "scoreboard players operation #m r2tmp *= #d r2tmp",
        "scoreboard players operation @s money += #m r2tmp",
    ])
    # macro: award pct*100 of the current level need
    emit_fn("xp/award_pct", [
        "scoreboard players operation #a r2tmp = @s need",
        "scoreboard players operation #a r2tmp /= #100 r2c",
        "scoreboard players operation #a r2tmp *= $(pct)",
        "scoreboard players operation #a r2tmp /= #100 r2c",
        "scoreboard players operation @s xp += #a r2tmp",
        '$tellraw @s ["",{"text":"✦ +$(pct)% опыта до уровня","color":"green"}]',
    ])


# --------------------------------------------------------------------- levels
def gen_levels():
    lines = [
        "scoreboard players operation @s xp -= @s need",
        "scoreboard players add @s lvl 1",
    ]
    for lvl in range(31, 101):
        lines.append(
            f"execute if score @s lvl matches {lvl} run scoreboard players set @s need {C.NEED[lvl]}")
    lines += [
        "scoreboard players add @s mmax 4",
        "scoreboard players operation @s mana = @s mmax",
    ]
    for lvl in range(31, 101):
        lines.append(
            f"execute if score @s lvl matches {lvl} run attribute @s minecraft:max_health base set {19 + lvl}")
    lines += [
        "effect give @s minecraft:instant_health 1 4",
        "playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1",
        txt_ := "execute as @s run tellraw @s " + j([
            "", T("✦ Новый уровень Реалма: ", "gold"),
            {"score": {"name": "@s", "objective": "lvl"}, "color": "yellow"},
            T("  (урон +3% за уровень, мана +4)", "gray")]),
        "execute if score @s lvl matches 100 run tellraw @s " + j([
            "", T("Предел Реалма II достигнут: 100 уровень.", "light_purple", bold=True)]),
    ]
    emit_fn("level/up", lines)


# ----------------------------------------------------------------------- mobs
def gen_mobs():
    by_region = {r: [] for r in range(1, 6)}
    for m in C.MOBS:
        by_region[m["region"]].append(m)
    for m in C.MOBS:
        region = m["region"]
        hp = m["hp"] * (2.2 if m["elite"] else 1.0)
        sword, helmet = GEAR[region]
        name = ("Элитный " if m["elite"] else "") + m["name"]
        color = "gold" if m["elite"] else "gray"
        nbtstr = (
            '{Tags:["r2m","r2_m%(id)d","r2_r%(r)d"],'
            'CustomName:\'{"text":"%(name)s","color":"%(color)s","italic":false}\','
            'CustomNameVisible:0b,PersistenceRequired:1b,'
            "attributes:[{id:\"minecraft:max_health\",base:%(hp).1f},"
            "{id:\"minecraft:attack_damage\",base:%(dmg).1f},"
            "{id:\"minecraft:movement_speed\",base:%(spd).3f},"
            "{id:\"minecraft:follow_range\",base:32.0},"
            "{id:\"minecraft:knockback_resistance\",base:0.2}],"
            "Health:%(hp).1ff,"
            'HandItems:[{id:"%(sword)s",count:1},{}],'
            'ArmorItems:[{id:"%(helmet)s",count:1},{},{},{}],'
            "HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],"
            'DeathLootTable:"eivar2:loot/r%(r)d"}'
        ) % {"id": m["id"], "r": region, "name": name, "color": color,
             "hp": hp, "dmg": m["dmg"], "spd": m["speed"],
             "sword": sword, "helmet": helmet}
        emit_fn(f"mob/{m['id']}", [
            f"execute at @s anchored eyes positioned ^ ^ ^6 run summon {m['base']} ~ ~ ~ {nbtstr}",
        ])

    for region in range(1, 6):
        ids = [m["id"] for m in by_region[region]]
        lines = ["execute store result score #r r2tmp run random value 1..30"]
        for i, mob_id in enumerate(ids, start=1):
            lines.append(f"execute if score #r r2tmp matches {i} run function eivar2:mob/{mob_id}")
        emit_fn(f"mob/pick/{region}", lines)

    spawner = []
    for region in range(1, 6):
        spawner.append(
            f"execute as @a[tag=r2_zone_{region},y=..150] at @s "
            f"unless entity @e[tag=r2m,distance=..56,limit=12] "
            f"run function eivar2:mob/pick/{region}")
    spawner += [
        "execute as @e[tag=r2m] at @s unless entity @a[distance=..96] run kill @s",
    ]
    emit_fn("mob/spawner", spawner)


# ---------------------------------------------------------------------- bosses
def gen_bosses():
    tick = []
    for b in C.BOSSES:
        base = BOSS_BASE[b["region"]][(b["id"] - 1) % 5]
        region = b["region"]
        nbtstr = (
            '{Tags:["r2b","r2_m","r2_b%(id)d","r2_r%(r)d"],'
            'CustomName:\'{"text":"%(name)s","color":"red","italic":false,"bold":true}\','
            'CustomNameVisible:1b,PersistenceRequired:1b,'
            "attributes:[{id:\"minecraft:max_health\",base:%(hp).1f},"
            "{id:\"minecraft:attack_damage\",base:%(dmg).1f},"
            "{id:\"minecraft:movement_speed\",base:0.28},"
            "{id:\"minecraft:follow_range\",base:48.0},"
            "{id:\"minecraft:knockback_resistance\",base:1.0},"
            "{id:\"minecraft:armor\",base:%(armor)d}],"
            "Health:%(hp).1ff,"
            'HandItems:[{id:"%(sword)s",count:1},{}],'
            'ArmorItems:[{id:"%(helmet)s",count:1},{},{},{}],'
            "HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],"
            "DeathLootTable:\"eivar2:loot/boss%(r)d\"}"
        ) % {"id": b["id"], "r": region, "name": b["name"], "hp": b["hp"],
             "dmg": b["dmg"], "armor": 2 * region,
             "sword": GEAR[region][0], "helmet": GEAR[region][1]}
        emit_fn(f"boss/{b['id']}/spawn", [
            f"summon {base} ^ ^ ^4 {nbtstr}",
            "execute at @s run summon minecraft:marker ~ ~ ~ "
            f'{{Tags:["r2bc","r2bc{b["id"]}"]}}',
            f"scoreboard players set #b{b['id']} r2state 1",
            f"bossbar set {NS}:b{b['id']} players @a",
            f"bossbar set {NS}:b{b['id']} visible true",
            f"bossbar set {NS}:b{b['id']} name " + j([T(b["name"], "red", bold=True)]),
            f"bossbar set {NS}:b{b['id']} value {b['hp']}",
            "playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7",
            'tellraw @a ["",{"text":"' + b["name"] + ' пробуждается!","color":"red","bold":true}]',
        ])

        a = b["abilities"]
        ai = [
            "scoreboard players add @s r2ait 1",
            f"execute if score @s r2ait matches 6 run function eivar2:ability/{a[0]} "
            f"{{radius:6,dmg:{b['dmg']}}}",
            f"execute if score @s r2ait matches 12 run function eivar2:ability/{a[1]} "
            f"{{radius:8,dmg:{round(b['dmg'] * 0.8, 1)}}}",
        ]
        if len(a) > 2:
            ai.append(f"execute if score @s r2ait matches 18 run function eivar2:ability/{a[2]} "
                      f"{{radius:10,dmg:{round(b['dmg'] * 0.6, 1)}}}")
        if len(a) > 3:
            ai.append(f"execute if score @s r2ait matches 24 run function eivar2:ability/{a[3]} "
                      f"{{radius:12,dmg:{round(b['dmg'] * 0.5, 1)}}}")
        ai.append("execute if score @s r2ait matches 24.. run scoreboard players set @s r2ait 0")
        emit_fn(f"boss/{b['id']}/ai", ai)

        pct = int(round(b["xp_pct"] * 100))
        emit_fn(f"boss/{b['id']}/die", [
            f"bossbar set {NS}:b{b['id']} visible false",
            "execute at @e[tag=r2bc%d] run function eivar2:boss/%d/reward" % (b["id"], b["id"]),
            f"execute at @e[tag=r2bc{b['id']}] run tellraw @a "
            '["",{"text":"' + b["name"] + ' повержен!","color":"gold","bold":true}]',
            "kill @e[tag=r2bc%d]" % b["id"],
            f"scoreboard players set #b{b['id']} r2state 0",
        ])
        emit_fn(f"boss/{b['id']}/reward", [
            f"execute as @a[distance=..60] run tag @s add r2bd{b['id']}",
            f"execute as @a[distance=..60] run function eivar2:xp/award_pct {{pct:{pct}}}",
            f"execute as @a[distance=..60] run scoreboard players add @s money {b['money']}",
            f"execute at @s run playsound minecraft:ui.toast.challenge_complete player @a ~ ~ ~ 1 1",
        ])

        tick.append(f"execute as @e[tag=r2_b{b['id']},limit=1] at @s run function eivar2:boss/{b['id']}/ai")
        tick.append(f"execute if score #b{b['id']} r2state matches 1 unless entity @e[tag=r2_b{b['id']}] "
                    f"run function eivar2:boss/{b['id']}/die")
        tick.append(f"execute if entity @e[tag=r2_b{b['id']}] store result bossbar {NS}:b{b['id']} value "
                    f"run data get entity @e[tag=r2_b{b['id']},limit=1] Health 1")
    emit_fn("boss/tick", tick)

    # shared ability implementations (macros)
    ab = {
        "cleave": ["$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack",
                   "particle minecraft:sweep_attack ~ ~1 ~ 1 1 1 0.2 20",
                   "playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 1"],
        "shockwave": ["$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack",
                      "particle minecraft:explosion ~ ~ ~ 3 0.4 3 0.1 12",
                      "playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.6"],
        "arrow_rain": ["$execute as @a[distance=..$(radius)] run particle minecraft:crit ~ ~3 ~ 1 1 1 0.4 30",
                       "$damage @a[distance=..$(radius)] $(dmg) minecraft:arrow",
                       "playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1 1.2"],
        "flame_burst": ["$damage @a[distance=..$(radius)] $(dmg) minecraft:on_fire",
                        "particle minecraft:flame ~ ~1 ~ 2 1 2 0.05 60",
                        "playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1 0.8"],
        "frost_nova": ["$damage @a[distance=..$(radius)] $(dmg) minecraft:freeze",
                       "execute as @a[distance=..8] run effect give @s minecraft:slowness 4 1 true",
                       "particle minecraft:snowflake ~ ~1 ~ 2 1 2 0.1 40",
                       "playsound minecraft:block.glass.break hostile @a ~ ~ ~ 1 0.6"],
        "void_grasp": ["$damage @a[distance=..$(radius)] $(dmg) minecraft:magic",
                       "execute as @a[distance=..10] run effect give @s minecraft:darkness 4 0 true",
                       "particle minecraft:portal ~ ~1 ~ 2 1 2 0.4 60",
                       "playsound minecraft:entity.enderman.portal hostile @a ~ ~ ~ 1 0.8"],
        "summon": ["execute at @s run summon minecraft:zombie ~2 ~ ~ "
                   "{Tags:[\"r2m\",\"r2_r1\"],PersistenceRequired:1b,"
                   "attributes:[{id:\"minecraft:max_health\",base:120.0}],Health:120f}",
                   "particle minecraft:cloud ~ ~1 ~ 1 0.5 1 0.05 20",
                   "playsound minecraft:entity.evoker.cast_spell hostile @a ~ ~ ~ 1 1"],
        "drain": ["$execute as @a[distance=..$(radius)] run damage @s $(dmg) minecraft:magic",
                  "execute as @s run effect give @s minecraft:regeneration 3 1 true",
                  "particle minecraft:heart ~ ~2 ~ 1 0.6 1 0.1 10",
                  "playsound minecraft:entity.witch.drink hostile @a ~ ~ ~ 1 1"],
        "dash": ["execute at @s anchored eyes positioned ^ ^ ^ run tp @s ~ ~ ~",
                 "execute at @s run particle minecraft:cloud ~ ~ ~ 0.6 0.6 0.6 0.05 20",
                 "$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack",
                 "playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1 1"],
        "warcry": ["execute as @a[distance=..12] run effect give @s minecraft:weakness 5 0 true",
                   "execute as @e[tag=r2m,distance=..16] run effect give @s minecraft:speed 8 0 true",
                   "playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1 0.8"],
        "meteor": ["$execute at @a[distance=..$(radius)] run summon minecraft:marker ~ ~10 ~ "
                   "{Tags:[\"r2meteor\"]}",
                   "$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack",
                   "particle minecraft:lava ~ ~1 ~ 3 2 3 0.2 60",
                   "playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1 0.5"],
        "curse": ["execute as @a[distance=..14] run effect give @s minecraft:mining_fatigue 8 1 true",
                  "$damage @a[distance=..$(radius)] $(dmg) minecraft:magic",
                  "particle minecraft:soul ~ ~1 ~ 2 1 2 0.1 40",
                  "playsound minecraft:entity.wither.ambient hostile @a ~ ~ ~ 1 0.7"],
    }
    for name, lines in ab.items():
        emit_fn(f"ability/{name}", lines)

    lines = []
    for b in C.BOSSES:
        lines.append(f"execute if score #b r2tmp matches {b['id']} run function eivar2:boss/{b['id']}/spawn")
    lines.append("execute if entity @s[tag=r2_in] run clear @s minecraft:fire_charge 1")
    emit_fn("boss/summon_any", lines)



# ------------------------------------------------------------------------ uses
def gen_use():
    emit_fn("use/init", [
        "scoreboard players operation @s r2lb = @s r2use_book",
        "scoreboard players operation @s r2ls = @s r2use_seal",
        "scoreboard players operation @s r2lk = @s r2use_key",
        "tag @s add r2_uinit",
    ])
    emit_fn("use/check", [
        "execute unless entity @s[tag=r2_uinit] run function eivar2:use/init",
        # quest book
        "scoreboard players operation #c r2tmp = @s r2use_book",
        "scoreboard players operation #c r2tmp -= @s r2lb",
        "scoreboard players operation @s r2lb = @s r2use_book",
        "execute if score #c r2tmp matches 1.. run function eivar2:menu/open",
        # realm key
        "scoreboard players operation #c r2tmp = @s r2use_key",
        "scoreboard players operation #c r2tmp -= @s r2lk",
        "scoreboard players operation @s r2lk = @s r2use_key",
        "execute if score #c r2tmp matches 1.. if score @s lvl matches 30.. run function eivar2:realm/enter",
        # boss seal
        "scoreboard players operation #c r2tmp = @s r2use_seal",
        "scoreboard players operation #c r2tmp -= @s r2ls",
        "scoreboard players operation @s r2ls = @s r2use_seal",
        "execute if score #c r2tmp matches 1.. if score @s r2seal matches 1.. run function eivar2:boss/from_seal",
    ])
    emit_fn("boss/from_seal", [
        "scoreboard players operation #b r2tmp = @s r2seal",
        "execute if entity @s[tag=r2_in] run function eivar2:boss/summon_any",
        "scoreboard players set @s r2seal 0",
    ])


# ---------------------------------------------------------------------- quests
def _quest_color(kind):
    return {"boss": "red", "kill": "yellow", "collect": "aqua", "explore": "green"}[kind]


def gen_quests():
    for q in C.QUESTS:
        qid = q["id"]
        lvl = max(q["lvl"], 30)
        lines = [
            f"execute unless score @s lvl matches {lvl}.. run return run tellraw @s "
            + j(["", T(f"Нужен уровень {lvl}.", "red")]),
            f"execute if entity @s[tag=r2q{qid}d] run return run tellraw @s "
            + j(["", T("Задание уже выполнено.", "gray")]),
            f"execute if entity @s[tag=r2q{qid}a] run return run tellraw @s "
            + j(["", T("Задание уже взято.", "yellow")]),
            f"execute unless entity @s[tag=r2_in] run return run tellraw @s "
            + j(["", T("Задания Реалма выдаются только внутри Реалма II.", "red")]),
            f"tag @s add r2q{qid}a",
        ]
        if q["kind"] == "kill":
            code = SHORT[q["base"]]
            lines.append(f"scoreboard players operation @s r2b{qid} = @s r2k_{code}")
        if q["kind"] == "boss":
            lines += [
                f"scoreboard players set @s r2seal {q['boss']}",
                "give @s minecraft:fire_charge[minecraft:custom_name="
                + j({"text": f"Печать: {q['name'].split(': ', 1)[-1]}",
                     "color": "red", "italic": False})
                + ",minecraft:max_stack_size=1,minecraft:custom_data={r2seal:1b}]",
            ]
        lines.append("tellraw @s " + j([
            "", T("✦ Задание взято: ", "gold"), T(q["name"], _quest_color(q["kind"]), bold=True),
            T("  —  ", "gray"), T(q["text"], "white")]))
        emit_fn(f"quest/a{qid}", lines)

        done = [
            f"tag @s remove r2q{qid}a",
            f"tag @s add r2q{qid}d",
            f"function eivar2:xp/award_pct {{pct:{int(round(q['xp_pct'] * 100))}}}",
            f"scoreboard players add @s money {q['money']}",
        ]
        if q["kind"] == "collect":
            done.append(f"clear @s {q['item']} {q['count']}")
        done.append("tellraw @s " + j([
            "", T("✔ Задание выполнено: ", "green"), T(q["name"], _quest_color(q["kind"]), bold=True),
            T(f"  +{q['money']} монет", "gold")]))
        emit_fn(f"quest/d{qid}", done)

    # per-region checks
    for region in range(1, 6):
        lines = []
        for q in [x for x in C.QUESTS if x["region"] == region]:
            qid = q["id"]
            if q["kind"] == "boss":
                lines.append(
                    f"execute as @a[tag=r2q{qid}a] if entity @s[tag=r2bd{q['boss']}] "
                    f"run function eivar2:quest/d{qid}")
            elif q["kind"] == "kill":
                code = SHORT[q["base"]]
                lines += [
                    f"execute as @a[tag=r2q{qid}a] run scoreboard players operation #c r2tmp = @s r2k_{code}",
                    f"execute as @a[tag=r2q{qid}a] run scoreboard players operation #c r2tmp -= @s r2b{qid}",
                    f"execute as @a[tag=r2q{qid}a] if score #c r2tmp matches {q['count']}.. "
                    f"run function eivar2:quest/d{qid}",
                ]
            elif q["kind"] == "collect":
                lines += [
                    f"execute as @a[tag=r2q{qid}a] store result score #c r2tmp "
                    f"run clear @s {q['item']} 0",
                    f"execute as @a[tag=r2q{qid}a] if score #c r2tmp matches {q['count']}.. "
                    f"run function eivar2:quest/d{qid}",
                ]
            else:  # explore
                radius_mid = sum(C.REGIONS[region - 1]["radius"]) // 2
                import math
                angle = math.radians(60 * ((qid - 1) % 6) + 17 * region)
                x = int(round(math.cos(angle) * radius_mid))
                z = int(round(math.sin(angle) * radius_mid))
                lines.append(
                    f"execute as @a[tag=r2q{qid}a] if entity @s[x={x - 40},dx=80,z={z - 40},dz=80] "
                    f"run function eivar2:quest/d{qid}")
        emit_fn(f"quest/check{region}", lines)

    emit_fn("quest/check_all", [f"function eivar2:quest/check{r}" for r in range(1, 6)])


# ------------------------------------------------------------------------ menu
def gen_menu():
    regions = [f"function eivar2:menu/list{r}" for r in range(1, 6)]
    head = ["", T("════ ", "dark_gray"), T("Задания Реалма II", "gold", bold=True),
            T(" ════", "dark_gray")]
    lines = ["tellraw @s " + j(head)]
    for i, region in enumerate(C.REGIONS, start=1):
        lines.append("tellraw @s " + j([
            "", T("[ ", "dark_gray"),
            T(f"{region['name']}  (ур. {region['lvl'][0]}–{region['lvl'][1]})", "yellow",
              extra=[{"text": " →", "color": "gray"}]),
            {"text": "  открыть", "color": "dark_gray",
             "click_event": {"action": "run_command", "value": f"function eivar2:menu/list{i}"}},
        ]))
    lines.append("tellraw @s " + j(["", {"text": "[ Атлас боссов ]", "color": "red",
                                          "click_event": {"action": "run_command",
                                                          "value": "function eivar2:menu/bosses"}}]))
    lines.append("tellraw @s " + j(["", {"text": "[ Покинуть Реалм ]", "color": "red",
                                          "click_event": {"action": "run_command",
                                                          "value": "function eivar2:realm/leave"}}]))
    emit_fn("menu/open", lines)

    for region in range(1, 6):
        lines = ["tellraw @s " + j(["", T(C.REGIONS[region - 1]["name"], "gold", bold=True)])]
        for q in [x for x in C.QUESTS if x["region"] == region]:
            qid = q["id"]
            lines.append("tellraw @s " + j([
                "", {"text": "[Взять] ", "color": "green",
                     "click_event": {"action": "run_command",
                                     "value": f"function eivar2:quest/a{qid}"}},
                {"text": f"ур.{max(q['lvl'], 30)}  ", "color": "gray"},
                {"text": q["name"], "color": _quest_color(q["kind"])},
            ]))
        emit_fn(f"menu/list{region}", lines)



def gen_boss_arenas():
    """Fixed sky arenas: every boss has a known (x, z) at y=200."""
    for b in C.BOSSES:
        c = b["coords"]
        x, z, y = c["x"], c["z"], c["y"]
        pos = f"positioned {x} {y} {z}"
        marker_name = j({"text": b["name"], "color": "red"})
        lines = [
            # сначала перенос — чанк арены загружается, дальше блоки ставятся гарантированно
            f"execute in eivar2:realm2 run tp @s {x} {y + 2} {z} 0 0",
            f"execute in eivar2:realm2 {pos} run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 "
            f"minecraft:polished_blackstone_bricks replace",
            f"execute in eivar2:realm2 {pos} run fill ~-7 ~-2 ~-7 ~7 ~-2 ~7 "
            f"minecraft:stone replace",
            f"execute in eivar2:realm2 {pos} run fill ~-7 ~ ~-7 ~7 ~2 ~-7 "
            f"minecraft:polished_blackstone_brick_wall replace",
            f"execute in eivar2:realm2 {pos} run fill ~-7 ~ ~7 ~7 ~2 ~7 "
            f"minecraft:polished_blackstone_brick_wall replace",
            f"execute in eivar2:realm2 {pos} run fill ~-7 ~ ~-7 ~-7 ~2 ~7 "
            f"minecraft:polished_blackstone_brick_wall replace",
            f"execute in eivar2:realm2 {pos} run fill ~7 ~ ~-7 ~7 ~2 ~7 "
            f"minecraft:polished_blackstone_brick_wall replace",
            f"execute in eivar2:realm2 {pos} run fill ~-1 ~ ~-1 ~1 ~ ~1 "
            f"minecraft:gilded_blackstone replace",
            "tag @s add r2_in",
            "execute in eivar2:realm2 run effect give @s minecraft:slow_falling 30 0 true",
            "function eivar2:realm/give_book",
            f"execute in eivar2:realm2 {pos} run summon minecraft:armor_stand ~ ~5 ~ "
            + "{" + f'"Tags":["r2altar"],"Invisible":1b,"Marker":1b,"Glowing":1b,'
            + f'"CustomNameVisible":1b,"Invulnerable":1b,"CustomName":{marker_name}' + "}",
            "tellraw @s " + j([
                "", T("Арена: ", "dark_gray"), T(b["name"], "red", bold=True),
                T(f"  ур.{b['lvl']} · {b['hp']:,} HP · регион {b['region']}", "gray")]),
            f"execute if score #b{b['id']} r2state matches 1 run playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1 1",
            f"execute if score #b{b['id']} r2state matches 1 run tellraw @s " + j([
                "", T(f"Босс уже здесь — {b['name']} ждёт на арене.", "red")]),
            f"execute unless score #b{b['id']} r2state matches 1 "
            f"in eivar2:realm2 positioned {x} {y + 2} {z} rotated 0 0 "
            f"run function eivar2:boss/{b['id']}/spawn",
            "playsound minecraft:block.end_portal.spawn player @s ~ ~ ~ 1 1",
        ]
        emit_fn(f"boss/tp/{b['id']}", lines)

    # atlas menu
    menu = ["tellraw @s " + j(["", T("════ ", "dark_gray"),
                               T("Атлас боссов", "red", bold=True),
                               T(" ════", "dark_gray")])]
    for region in C.REGIONS:
        menu.append("tellraw @s " + j([
            "", T(f"[{region['name']}  ур. {region['lvl'][0]}–{region['lvl'][1]}] ", "yellow",
                  extra=[{"text": "открыть", "color": "dark_gray",
                          "click_event": {"action": "run_command",
                                          "value": f"function eivar2:menu/bosses/{region['id']}"}}])]))
    menu.append("tellraw @s " + j(["", {"text": "[ Назад к заданиям ]", "color": "gray",
                                        "click_event": {"action": "run_command",
                                                        "value": "function eivar2:menu/open"}}]))
    emit_fn("menu/bosses", menu)

    for region in C.REGIONS:
        lines = ["tellraw @s " + j(["", T(region["name"], "red", bold=True)])]
        for b in [x for x in C.BOSSES if x["region"] == region["id"]]:
            c = b["coords"]
            lines.append("tellraw @s " + j([
                "", {"text": "[ТП] ", "color": "aqua",
                     "click_event": {"action": "run_command",
                                     "value": f"function eivar2:boss/tp/{b['id']}"}},
                {"text": f"{b['name']}  ", "color": "white"},
                {"text": f"x{c['x']} z{c['z']}  ур.{b['lvl']}  {b['hp']:,} HP", "color": "gray"},
            ]))
        emit_fn(f"menu/bosses/{region['id']}", lines)

    emit_fn("selftest", [
        "tellraw @s " + j(["", T("Проверка пака eivar2", "gold", bold=True),
                           T("  (v1.1)", "gray")]),
        "scoreboard players set #h r2tmp 0",
        "execute in eivar2:realm2 positioned 0 198 0 if block ~ ~ ~ minecraft:polished_deepslate "
        "run scoreboard players set #h r2tmp 1",
        'execute if score #h r2tmp matches 1 run tellraw @s '
        + j(["", T("Хаб в 0 200 0: ", "gray"), T("построен", "green")]),
        'execute if score #h r2tmp matches 0 run tellraw @s '
        + j(["", T("Хаб в 0 200 0: ", "gray"), T("нет — /function eivar2:realm/hub", "red")]),
        "execute in eivar2:realm2 store result score #nb r2tmp if entity @e[tag=r2_b]",
        "tellraw @s " + j(["", T("Боссов сейчас в реалме: ", "gray"),
                           {"score": {"name": "#nb", "objective": "r2tmp"}}]),
        "execute in eivar2:realm2 store result score #nm r2tmp if entity @e[tag=r2m]",
        "tellraw @s " + j(["", T("Мобов реалма: ", "gray"),
                           {"score": {"name": "#nm", "objective": "r2tmp"}}]),
        "execute in eivar2:realm2 store result score #np r2tmp if entity @a[tag=r2_in]",
        "tellraw @s " + j(["", T("Игроков внутри реалма: ", "gray"),
                           {"score": {"name": "#np", "objective": "r2tmp"}}]),
        "execute store result score #lv r2tmp run scoreboard players get @s lvl",
        "tellraw @s " + j(["", T("Твой уровень: ", "gray"),
                           {"score": {"name": "#lv", "objective": "r2tmp"}}]),
        "tellraw @s " + j(["", T("Если хаб «построен», а босс не появился — ", "gray"),
                           T("зайди через /function eivar2:boss/tp/74", "aqua")]),
    ])

    emit_fn("help", [
        "tellraw @s " + j(["", T("Реалм II — быстрые команды", "gold", bold=True)]),
        "tellraw @s " + j(["", T("/execute in eivar2:realm2 run tp @s 0 200 0", "aqua"),
                           T("  — телепорт в реалм", "gray")]),
        "tellraw @s " + j(["", T("/function eivar2:realm/enter", "aqua"),
                           T("  — вход с выдачей книги и Осколка", "gray")]),
        "tellraw @s " + j(["", T("/function eivar2:menu/open", "aqua"),
                           T("  — меню заданий", "gray")]),
        "tellraw @s " + j(["", T("/function eivar2:menu/bosses", "aqua"),
                           T("  — атлас боссов с телепортом", "gray")]),
        "tellraw @s " + j(["", T("/function eivar2:boss/tp/1 … /90", "aqua"),
                           T("  — арена босса по номеру (1–90)", "gray")]),
    ])


if __name__ == "__main__":
    if os.path.isdir(OUT):
        shutil.rmtree(OUT)
    gen_world()
    gen_structures()
    gen_loot()
    gen_core()
    gen_realm()
    gen_xp()
    gen_levels()
    gen_mobs()
    gen_bosses()
    gen_use()
    gen_quests()
    gen_menu()
    gen_boss_arenas()
    print(f"generated {len(files)} files into {OUT}")
