#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Генератор хоррор-карты «Пеннивайз: красные шарики» (namespace horror, Java 1.21.4).
Большая карта строится датапаком при первом входе: особняк, канализация-лабиринт,
цирк/ярмарка. Монстр Пеннивайз (зомби с белым костюмом), главы, погони, скримеры,
прятки за бочками. Полное прохождение ~10 минут.
Запуск: python3 tools/generate_horror_datapack.py -> horror-pennywise/
"""
import json
import os
import random
import shutil

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(os.path.dirname(HERE), "horror-pennywise")
FN = os.path.join(ROOT, "data", "horror", "function")


def w(rel, text):
    path = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text if text.endswith("\n") else text + "\n")


def fn(name, text):
    w(os.path.join("data/horror/function", name + ".mcfunction"), text)


def jstr(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def F(x1, y1, z1, x2, y2, z2, b):
    return f"fill ~{x1} ~{y1} ~{z1} ~{x2} ~{y2} ~{z2} {b}"


def S(x, y, z, b):
    return f"setblock ~{x} ~{y} ~{z} {b}"


def marker(x, y, z, tag):
    return (f"summon minecraft:armor_stand ~{x} ~{y} ~{z} "
            f"{{Tags:[\"{tag}\"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}}")


PHRASES = [
    "Ты тоже будешь плавать...",
    "Обожаю запах страха...",
    "Останься поиграть со мной...",
    "Красные шарики ведут прямо ко мне...",
    "Не прячься. Я всё равно найду...",
    "Слышишь, как капает вода?",
    "Давай играть в прятки. Ты водишь — я ищу...",
    "Я вижу тебя. Там, в темноте...",
]


def main():
    if os.path.isdir(ROOT):
        shutil.rmtree(ROOT)
    os.makedirs(FN, exist_ok=True)

    w("pack.mcmeta", jstr({"pack": {
        "pack_format": 61,
        "supported_formats": {"min_inclusive": 61, "max_inclusive": 9999},
        "description": "Пеннивайз: хоррор-карта. Особняк, канализация, цирк, погони и скримеры. ~10 минут прохождения",
    }}))
    w("data/minecraft/tags/function/load.json", jstr({"values": ["horror:load"]}))
    w("data/minecraft/tags/function/tick.json", jstr({"values": ["horror:tick"]}))

    fn("load", """# horror: загрузка. Глобальные значения ставим только если ещё не заданы (/reload не сбрасывает прогресс)
gamerule sendCommandFeedback false
gamerule doMobSpawning false
difficulty hard
scoreboard objectives add horror_var dummy
scoreboard objectives add horror_prog dummy
scoreboard objectives add horror_joined dummy
scoreboard objectives add horror_deaths deathCount
scoreboard objectives add horror_lastdeath dummy
scoreboard objectives add horror_reset trigger
scoreboard objectives add hpx dummy
scoreboard objectives add hpy dummy
scoreboard objectives add hpz dummy
scoreboard objectives add horror_sec dummy
scoreboard objectives add horror_enter dummy
execute unless score #chapter horror_var matches 0.. run scoreboard players set #chapter horror_var 0
execute unless score #balloons horror_var matches 0.. run scoreboard players set #balloons horror_var 0
execute unless score #built horror_var matches 0.. run scoreboard players set #built horror_var 0
execute unless score #mstate horror_var matches 0.. run scoreboard players set #mstate horror_var 0
execute unless score #mtimer horror_var matches 0.. run scoreboard players set #mtimer horror_var 0
execute unless score #ambtimer horror_var matches 0.. run scoreboard players set #ambtimer horror_var 600
execute unless score #scareflag horror_var matches 0.. run scoreboard players set #scareflag horror_var 0
execute unless score #pages horror_var matches 0.. run scoreboard players set #pages horror_var 0
execute unless score #finaltimer horror_var matches 0.. run scoreboard players set #finaltimer horror_var 140
scoreboard players set #600 horror_var 600
scoreboard players set #1000 horror_var 1000
scoreboard players set #1800 horror_var 1800
bossbar add horror:timer {"text":"🎈 Пеннивайз где-то рядом...","color":"red","bold":true}
bossbar set horror:timer color red
bossbar set horror:timer max 10000
bossbar set horror:timer visible true
scoreboard objectives modify horror_prog displayname {"text":"🎈 Глав пройдено","color":"dark_red","bold":true}
scoreboard objectives setdisplay sidebar horror_prog
""")

    fn("tick", """execute as @a run function horror:tick_player
execute if entity @a run function horror:monster/tick_global
""")

    fn("tick_player", """execute unless score @s horror_joined matches 1 run function horror:init_player
execute if score @s horror_reset matches 1.. run function horror:reset
scoreboard players enable @s horror_reset
execute store result score @s hpx run data get entity @s Pos[0] 1
execute store result score @s hpy run data get entity @s Pos[1] 1
execute store result score @s hpz run data get entity @s Pos[2] 1
execute if score @s horror_deaths > @s horror_lastdeath run function horror:on_death
scoreboard players operation @s horror_lastdeath = @s horror_deaths
execute if score #chapter horror_var matches 0 run function horror:ch0/check
execute if score #chapter horror_var matches 1 run function horror:ch1/check
execute if score #chapter horror_var matches 2 run function horror:ch2/check
execute if score #chapter horror_var matches 3 run function horror:ch3/check
execute if score #chapter horror_var matches 4 run function horror:ch4/check
function horror:pages/check
scoreboard players add @s horror_enter 1
execute if score @s horror_enter matches 100 run function horror:countdown/warn
execute if score @s horror_enter matches 140 run function horror:countdown/n3
execute if score @s horror_enter matches 160 run function horror:countdown/n2
execute if score @s horror_enter matches 180 run function horror:countdown/n1
execute if score @s horror_enter matches 200 run function horror:intro/join_scare
scoreboard players add @s horror_sec 1
execute if score @s horror_sec matches 20.. run function horror:actionbar
""")

    fn("init_player", """scoreboard players set @s horror_joined 1
scoreboard players set @s horror_lastdeath 0
scoreboard players set @s horror_prog 0
scoreboard players set @s horror_sec 0
scoreboard players set @s horror_enter 0
spreadplayers 0 0 0 1 false @s
execute unless score #built horror_var matches 1 run function horror:build/start
title @s title {"text":"🎈 Красные шарики","color":"dark_red","bold":true}
title @s subtitle {"text":"Найди особняк на востоке. Иди по красным столбикам.","color":"gray"}
tellraw @s {"text":"=== ПЕННИВАЙЗ: КРАСНЫЕ ШАРИКИ ===","color":"dark_red","bold":true}
tellraw @s {"text":"Дождь. Тьма. Особняк на востоке, за ним — канализация и цирк. Пройди все главы, собирай красные шарики и не попадайся ему.","color":"gray"}
tellraw @s {"text":"Прячься за бочками, когда он рядом: затаись вплотную к бочкам — он потеряет твой след.","color":"gray","italic":true}
tellraw @s {"text":"Спринт — Shift не поможет от него надолго. Беги и прячься.","color":"gray","italic":true}
give @s minecraft:torch 8
playsound minecraft:ambient.cave player @s ~ ~ ~ 0.7 0.6
""")

    fn("actionbar", """scoreboard players set @s horror_sec 0
bossbar set horror:timer players @a
execute if score #chapter horror_var matches 0 run title @s actionbar {"text":"Глава 1: иди на восток по красным столбикам к особняку","color":"gray","extra":[{"text":" 🎈","color":"red"}]}
execute if score #chapter horror_var matches 1 run title @s actionbar {"text":"Глава 1: найди ржавый ключ на втором этаже особняка","color":"white"}
execute if score #chapter horror_var matches 2 run title @s actionbar {"text":"Глава 2: ключ есть! Открой решётку у лестницы в подвал","color":"gold"}
execute if score #chapter horror_var matches 3 run title @s actionbar {"text":"Глава 3: собери красные шарики в канализации: ","color":"white","extra":[{"score":{"name":"#balloons","objective":"horror_var"},"color":"red"},{"text":"/5. Прячься за бочками!","color":"white"}]}
execute if score #chapter horror_var matches 4 run title @s actionbar {"text":"ФИНАЛ: БЕГИ К ВЫХОДУ У ЦИРКА! НЕ ДАЙ СЕБЯ ПОЙМАТЬ!","color":"red","bold":true}
execute if score #chapter horror_var matches 5 run title @s actionbar {"text":"🎈 Ты выбрался. Но клоун никогда не отпускает надолго...","color":"gold","italic":true}
""")

    fn("on_death", """tellraw @s {"text":"Ты очнулся у контрольной точки. Он всё ещё ищет тебя...","color":"red"}
scoreboard players set #mstate horror_var 0
scoreboard players set #mtimer horror_var 200
""")

    # ---------------- главы ----------------
    fn("ch0/check", """scoreboard players operation #zx1 horror_var = #ox horror_var
scoreboard players add #zx1 horror_var 52
scoreboard players operation #zx2 horror_var = #ox horror_var
scoreboard players add #zx2 horror_var 68
scoreboard players operation #zy1 horror_var = #oy horror_var
scoreboard players add #zy1 horror_var -2
scoreboard players operation #zy2 horror_var = #oy horror_var
scoreboard players add #zy2 horror_var 14
scoreboard players operation #zz1 horror_var = #oz horror_var
scoreboard players add #zz1 horror_var 4
scoreboard players operation #zz2 horror_var = #oz horror_var
scoreboard players add #zz2 horror_var 16
execute if score @s hpx >= #zx1 horror_var if score @s hpx <= #zx2 horror_var if score @s hpy >= #zy1 horror_var if score @s hpy <= #zy2 horror_var if score @s hpz >= #zz1 horror_var if score @s hpz <= #zz2 horror_var run function horror:ch1/enter
""")

    fn("ch1/enter", """scoreboard players set #chapter horror_var 1
scoreboard players set @s horror_prog 1
experience add @s 1 levels
execute at @s facing entity @s feet positioned ^ ^ ^3 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
tp @s facing entity @e[tag=horror_penny,limit=1]
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 0.4 1.2
effect give @s minecraft:blindness 1 0 true
effect give @s minecraft:darkness 2 0 true
damage @s 2 minecraft:magic
title @s title {"text":"🎈 НАШЁЛ ТЕБЯ","color":"dark_red","bold":true}
title @s subtitle {"text":"Он был прямо за дверью...","color":"gray"}
tellraw @s {"text":"[Пеннивайз] Ты тоже будешь плавать...","color":"dark_purple","italic":true}
schedule function horror:scare/vanish_house 20t
""")
    fn("ch1/check", """execute if score #scareflag horror_var matches 0 if score #chapter horror_var matches 1 run scoreboard players set #scareflag horror_var 1
execute at @e[tag=hkey,limit=1] if entity @s[distance=..2.2] run function horror:ch2/key_take
""")
    fn("ch2/key_take", """execute at @e[tag=hkey,limit=1] run kill @e[type=minecraft:armor_stand,tag=hkey,limit=1]
execute at @e[tag=hkey_item,limit=1] run kill @e[type=minecraft:item,tag=hkey_item,limit=1]
give @s minecraft:tripwire_hook 1
title @s title {"text":"🔑 Ржавый ключ","color":"gold","bold":true}
tellraw @s {"text":"Ржавый ключ от решётки подвала. Решётка — у лестницы на востоке первого этажа.","color":"gold"}
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.8
experience add @s 2 levels
scoreboard players set #chapter horror_var 2
schedule function horror:scare/whisper_delayed 60t
""")
    fn("ch2/check", """execute at @e[tag=hdoor,limit=1] if entity @s[distance=..2.5] if data entity @s Inventory[{id:"minecraft:tripwire_hook"}] run function horror:ch3/unlock
""")
    fn("ch3/unlock", """clear @s minecraft:tripwire_hook 1
execute at @e[tag=hdoor,limit=1] run fill ~-1 ~-1 ~-1 ~1 ~-1 ~1 minecraft:air
execute at @e[tag=hdoor,limit=1] run spawnpoint @a ~ ~ ~
title @s title {"text":"⬇ ВНИЗ, В КАНАЛИЗАЦИЮ","color":"dark_red","bold":true}
title @s subtitle {"text":"Спускайся по лестнице. Там темно и мокро...","color":"gray"}
tellraw @s {"text":"Решётка открыта. Оттуда пахнет сыростью и чем-то сладким...","color":"gray","italic":true}
playsound minecraft:entity.zombie.ambient player @s ~ ~ ~ 1.5 0.6
give @s minecraft:torch 16
scoreboard players set #chapter horror_var 3
scoreboard players set @s horror_prog 2
scoreboard players set #mtimer horror_var 300
experience add @s 2 levels
""")
    # шарики в канализации
    balloon_checks = [f'execute at @e[tag=hb{i},limit=1] if entity @s[distance=..2] run function horror:balloon/hb{i}\n' for i in range(1, 6)]
    fn("ch3/check", "".join(balloon_checks))
    for i in range(1, 6):
        fn(f"balloon/hb{i}", f"""execute at @e[tag=hb{i},limit=1] run fill ~ ~ ~ minecraft:air
execute at @e[tag=hb{i},limit=1] run kill @e[type=minecraft:armor_stand,tag=hb{i},limit=1]
function horror:balloon/collect
""")
    fn("balloon/collect", """scoreboard players add #balloons horror_var 1
give @s minecraft:red_wool 1
playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1.5 0.8
experience add @s 2 levels
tellraw @s {"text":"🎈 Красный шарик! Собрано: ","color":"red","extra":[{"score":{"name":"#balloons","objective":"horror_var"},"color":"gold"},{"text":"/5","color":"red"}]}
execute if score #balloons horror_var matches 5 run function horror:ch4/start
""")
    fn("ch4/start", """scoreboard players set #chapter horror_var 4
scoreboard players set @a horror_prog 3
execute at @e[tag=hcircus,limit=1] run tp @a ~ ~1 ~
execute at @e[tag=hcircus,limit=1] run spawnpoint @a ~ ~ ~
title @s title {"text":"🎪 БЕГИ К ВЫХОДУ!","color":"dark_red","bold":true}
title @s subtitle {"text":"Ворота на востоке. Он идёт за тобой. БЕГИ!","color":"red"}
tellraw @a {"text":"Сверху, из тьмы канализации, слышен смех. Ворота цирка — на востоке. Не останавливайся!","color":"red","bold":true}
playsound minecraft:entity.witch.ambient player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.enderman.scream player @a ~ ~ ~ 1.5 0.7
execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^3 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
scoreboard players set #mstate horror_var 4
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.34
experience add @s 3 levels
""")
    fn("ch4/check", """execute at @e[tag=hwin,limit=1] if entity @s[distance=..3] run function horror:win/scare
""")
    fn("win/scare", """scoreboard players set #chapter horror_var 5
scoreboard players set @a horror_prog 4
tp @s facing entity @e[tag=horror_penny,limit=1]
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.6
playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 0.6 1.1
effect give @s minecraft:blindness 1 0 true
title @s title {"text":"🎈 ПОПАЛСЯ!","color":"dark_red","bold":true}
schedule function horror:win/finish 20t
""")
    fn("win/finish", """execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~1 ~ 1 1 1 0.2 5
execute at @e[tag=hwin,limit=1] run particle minecraft:firework ~ ~2 ~ 2 2 2 0.3 80
scoreboard players set #mstate horror_var 0
scoreboard players set #mtimer horror_var 999999
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
title @a title {"text":"🏆 ТЫ ВЫБРАЛСЯ","color":"gold","bold":true}
title @a subtitle {"text":"Пеннивайз растворился во тьме... пока что","color":"yellow"}
tellraw @a {"text":"🏆 Ты прошёл особняк, канализацию и сбежал от Пеннивайза через цирк. Рассвет близко.","color":"gold","bold":true}
tellraw @a {"text":"Но где-то в темноте всё ещё качается красный шарик... 🎈","color":"gray","italic":true}
playsound minecraft:entity.player.levelup player @a ~ ~ ~ 1 1.2
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1
give @a minecraft:diamond 5
give @a minecraft:golden_apple 2
time set day
weather clear
""")

    # ---------------- скримеры и шёпот ----------------
    fn("scare/vanish_house", """execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.8 0.8 0.8 0.2 3
execute at @e[tag=horror_penny,limit=1] run playsound minecraft:entity.zombie.death master @a ~ ~ ~ 1 0.7
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
tellraw @a {"text":"Он исчез. Но в доме что-то ещё шевелится на втором этаже...","color":"gray","italic":true}
""")
    fn("scare/whisper_delayed", """function horror:scare/whisper
""")
    fn("scare/whisper", """execute store result score #r horror_var run random value 1..8
""" + "\n".join(
        f'execute if score #r horror_var matches {i} run tellraw @a {{"text":"[Пеннивайз шепчет] {p}","color":"dark_purple","italic":true}}'
        for i, p in enumerate(PHRASES, 1)) + """
playsound minecraft:entity.witch.ambient player @a[limit=1] ~ ~ ~ 1 0.8
bossbar set horror:timer name {"text":"🎈 Он где-то рядом...","color":"red"}
schedule function horror:scare/bossbar_back 100t
""")
    fn("scare/bossbar_back", """bossbar set horror:timer name {"text":"🎈 Пеннивайз где-то рядом...","color":"red","bold":true}
""")
    fn("scare/mini", """execute store result score #r horror_var run random value 1..6
execute if score #r horror_var matches 1 run effect give @a[limit=1] minecraft:darkness 1 0 true
execute if score #r horror_var matches 2 run function horror:monster/approach
execute if score #r horror_var matches 3 run function horror:scare/whisper
execute if score #r horror_var matches 4 run function horror:scare/footsteps
execute if score #r horror_var matches 5 run function horror:scare/balloonpop
execute if score #r horror_var matches 6 run function horror:scare/silhouette
execute as @a[limit=1] at @s run summon minecraft:lightning_bolt ~7 ~1 ~3
""")

    # ---------------- монстр Пеннивайз ----------------
    fn("monster/tick_global", """execute if score #mtimer horror_var matches 1.. run scoreboard players remove #mtimer horror_var 1
execute if score #ambtimer horror_var matches 1.. run scoreboard players remove #ambtimer horror_var 1
execute if score #chapter horror_var matches 2..4 if score #ambtimer horror_var matches ..0 run function horror:scare/mini
execute if score #ambtimer horror_var matches ..0 run function horror:monster/amb_reset
execute at @e[tag=hhide] if entity @a[distance=..3] run function horror:monster/hidden
execute if score #mstate horror_var matches 1 if score #mtimer horror_var matches ..0 run function horror:monster/start_chase
execute if score #mstate horror_var matches 0 if score #chapter horror_var matches 3..3 if score #mtimer horror_var matches ..0 run function horror:monster/approach
execute if score #mstate horror_var matches 2 run function horror:monster/chase_tick
execute if score #mstate horror_var matches 4 run function horror:monster/final_tick
""")
    fn("monster/amb_reset", """execute store result score #ambtimer horror_var run random value 900..1800
""")
    fn("monster/hidden", """execute if score #mstate horror_var matches 1..2 run function horror:monster/lose
""")
    fn("monster/lose", """scoreboard players set #mstate horror_var 0
execute store result score #mtimer horror_var run random value 300..600
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 25
tellraw @a {"text":"...он потерял твой след. Тишина. Пока что.","color":"gray","italic":true}
function horror:monster/to_den
""")
    fn("monster/to_den", """execute if score #chapter horror_var matches ..2 at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
execute if score #chapter horror_var matches 3 at @e[tag=hden2,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
execute if score #chapter horror_var matches 4.. at @e[tag=hden3,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
""")
    fn("monster/approach", """execute as @a[limit=1] rotated ~ ~ positioned ^ ^ ^-12 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.2
scoreboard players set #mstate horror_var 1
scoreboard players set #mtimer horror_var 40
playsound minecraft:entity.creeper.prime player @a[limit=1] ~ ~ ~ 1.5 0.8
tellraw @a {"text":"За спиной что-то шуршит. Не оборачивайся сразу...","color":"dark_purple","italic":true}
""")
    fn("monster/start_chase", """scoreboard players set #mstate horror_var 2
scoreboard players set #mtimer horror_var 400
execute if score #balloons horror_var matches 0 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.29
execute if score #balloons horror_var matches 1 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.3
execute if score #balloons horror_var matches 2 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.31
execute if score #balloons horror_var matches 3 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.32
execute if score #balloons horror_var matches 4 attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.33
playsound minecraft:entity.phantom.screech player @a ~ ~ ~ 1.5 0.9
playsound minecraft:entity.creeper.prime player @a ~ ~ ~ 1.5 1.1
title @a title {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ!","color":"dark_red","bold":true}
title @a subtitle {"text":"Беги! Прячься за бочки — вплотную к ним.","color":"red"}
bossbar set horror:timer name {"text":"🎈 ОН ИДЁТ ЗА ТОБОЙ! БЕГИ ИЛИ ПРЯЧЬСЯ!","color":"red","bold":true}
schedule function horror:scare/bossbar_back 200t
""")
    fn("monster/chase_tick", """execute if score #mtimer horror_var matches ..0 run function horror:monster/vanish
execute at @e[tag=horror_penny,limit=1] if entity @a[distance=35..] run function horror:monster/catchup
""")
    fn("monster/catchup", """execute as @a[limit=1] rotated ~ ~ positioned ^ ^ ^-10 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
""")
    fn("monster/vanish", """attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 1
scoreboard players set #mstate horror_var 0
execute store result score #mtimer horror_var run random value 600..1000
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 30
playsound minecraft:entity.zombie.death player @a ~ ~ ~ 1 0.7
tellraw @a {"text":"Он отстал. Но ненадолго.","color":"gray","italic":true}
function horror:monster/to_den
""")
    fn("monster/final_tick", """attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.34
execute at @e[tag=horror_penny,limit=1] if entity @a[distance=28..] run function horror:monster/catchup
execute if score #finaltimer horror_var matches 1.. run scoreboard players remove #finaltimer horror_var 1
execute if score #finaltimer horror_var matches ..0 run function horror:monster/final_lightning
""")

    # ---------------- интро, страницы дневника, лагерь, дополнительные пугалки ----------------
    fn("intro/start", """execute at @e[tag=horror_origin,limit=1] run summon minecraft:lightning_bolt ~8 ~5 ~0
execute at @e[tag=horror_origin,limit=1] run playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1 0.7
effect give @a minecraft:darkness 1 0 true
title @a title {"text":"Глава 1: Особняк","color":"dark_red","bold":true}
title @a subtitle {"text":"Дождь. Тьма. Красные столбики ведут на восток.","color":"gray"}
tellraw @a {"text":"Молния разрезала небо. Где-то между деревьями что-то качнулось... красное.","color":"gray","italic":true}
schedule function horror:intro/step2 60t
""")
    fn("intro/step2", """execute at @e[tag=horror_origin,limit=1] run tp @e[tag=horror_penny,limit=1] ~10 ~1 ~0
execute at @e[tag=horror_penny,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @a[limit=1]
playsound minecraft:entity.witch.ambient player @a ~ ~ ~ 1.5 0.8
tellraw @a {"text":"Между деревьями стоит ОН. Красный шарик в руке. Он просто смотрит.","color":"dark_purple","italic":true}
schedule function horror:intro/step3 60t
""")
    fn("intro/step3", """execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 25
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1.3
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
tellraw @a {"text":"ХЛОПОК. Шарик лопнул — и он исчез. Иди по красным столбикам на восток. Быстро.","color":"red","bold":true}
""")

    # обратный отсчёт перед скримером на 10-й секунде: предупреждение на 5-й, цифры 3-2-1 на 7-8-9-й
    fn("countdown/warn", """execute as @s rotated ~180 0 positioned ^ ^ ^3 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 1.5 0.6
effect give @s minecraft:darkness 1 0 true
tellraw @s {"text":"[5 секунд] Слышишь шаги за спиной? Что-то приближается...","color":"gray","italic":true}
""")
    fn("countdown/n3", """title times @s 0 30 5
title @s title {"text":"3","color":"dark_red","bold":true}
title @s subtitle {"text":"он уже рядом...","color":"gray"}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.7
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.5
tellraw @s {"text":"[3] Что-то идёт прямо к тебе...","color":"red"}
""")
    fn("countdown/n2", """title times @s 0 30 5
title @s title {"text":"2","color":"dark_red","bold":true}
title @s subtitle {"text":"НЕ ОБОРАЧИВАЙСЯ","color":"gold","bold":true}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.6
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.5
tellraw @s {"text":"[2] Оно почти дошло...","color":"red"}
""")
    fn("countdown/n1", """title times @s 0 30 5
title @s title {"text":"1","color":"red","bold":true}
title @s subtitle {"text":"ОНО ПРЯМО ЗА ТОБОЙ","color":"dark_red","bold":true}
playsound minecraft:block.note_block.bell player @s ~ ~ ~ 1.5 0.5
execute as @s rotated ~180 0 positioned ^ ^ ^2 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 2 0.4
tellraw @s {"text":"[1] НЕ ОБОРАЧИВАЙСЯ!!!","color":"dark_red","bold":true}
""")
    # скример ровно через 10 секунд (200 тиков): лицо на весь экран (ресурспак, шрифт horror:scream)
    # + гигантский Пеннивайз в упор перед камерой — даже без ресурспака перекрывает обзор
    fn("intro/join_scare", """attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0
attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 6
execute as @s rotated ~ 0 positioned ^ ^ ^5 run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @s feet
execute as @s rotated ~ 0 positioned ^ ^ ^10 run summon minecraft:lightning_bolt ~ ~ ~
title times @s 0 60 10
title @s title {"font":"horror:scream","text":"\\ue000"}
title @s subtitle {"text":"ОН ЗДЕСЬ","color":"red","bold":true}
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.5
playsound minecraft:entity.phantom.screech player @s ~ ~ ~ 2 0.6
playsound minecraft:entity.ghast.scream player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.warden.sonic_boom player @s ~ ~ ~ 2 1
playsound minecraft:entity.lightning_bolt.thunder player @s ~ ~ ~ 1.5 0.8
effect give @s minecraft:blindness 3 0 true
effect give @s minecraft:darkness 3 0 true
effect give @s minecraft:nausea 3 0 true
effect give @s minecraft:slowness 3 10 true
execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~6 ~ 0.8 2 0.8 0.1 10
schedule function horror:intro/join_gone 60t
""")
    fn("intro/join_gone", """effect clear @a[limit=1] minecraft:blindness
effect clear @a[limit=1] minecraft:darkness
effect clear @a[limit=1] minecraft:nausea
effect clear @a[limit=1] minecraft:slowness
attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 1
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~3 ~ 1.2 1.2 1.2 0.2 40
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1.2
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
title times @a 10 70 20
title @a title {"text":"БЕГИ НА ВОСТОК!","color":"red","bold":true}
tellraw @a {"text":"ХЛОПОК! Шарик лопнул — и он исчез. Иди на восток по красным столбикам. Сейчас.","color":"red","bold":true}
scoreboard players set #mstate horror_var 1
scoreboard players set #mtimer horror_var 100
""")

    page_checks = "".join(
        f"execute at @e[tag=hp{i},limit=1] if entity @s[distance=..2] run function horror:page/p{i}\n"
        for i in range(1, 9))
    fn("pages/check", page_checks.rstrip("\n"))
    FRAGMENTS = [
        "День 1. Дождь идёт третью неделю. Шарик у окна всё время поворачивается ко мне...",
        "День 2. Мы заколотили окна. Он всё равно внутри дома. Я слышу, как он считает ступеньки.",
        "День 3. Ключ спрятал наверху. Подвал не открывать. Что бы ни стучало оттуда.",
        "День 4. Он научился подражать голосам. Если услышишь маму — не отвечай.",
        "День 5. Канализация — его дом. Шары он развесил сам. Он ведёт меня по кругу.",
        "День 6. Бочки. Только бочки. Встань и замри вплотную — он проходит мимо. Проверено кровью.",
        "День 7. Цирк всё ещё стоит. Билеты никто не продаёт, но музыка играет каждую ночь.",
        "День 8. Если ты читаешь это — у восточных ворот есть выход. Беги и не оглядывайся.",
    ]
    for i, frag in enumerate(FRAGMENTS, 1):
        extra = "effect give @s minecraft:darkness 2 0 true\n" if i == 4 else ""
        fn(f"page/p{i}", f"""execute at @e[tag=hp{i},limit=1] run kill @e[type=minecraft:armor_stand,tag=hp{i},limit=1]
execute at @e[tag=hp{i},limit=1] run kill @e[type=minecraft:item,tag=hp{i}_item,limit=1]
scoreboard players add #pages horror_var 1
give @s minecraft:paper 1
experience add @s 1 levels
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 0.7
telleCHO @s
{extra}tellraw @s {{"text":"📄 Страница дневника ({i}/8): {frag}","color":"yellow","italic":true}}
""".replace("telleCHO @s\n", ""))

    fn("scare/footsteps", """execute as @a[limit=1] rotated ~ ~ positioned ^ ^ ^-3 run playsound minecraft:entity.zombie.step player @a[limit=1] ~ ~ ~ 2 0.8
tellraw @a {"text":"За спиной шаги. Медленные. Всё ближе...","color":"dark_purple","italic":true}
""")
    fn("scare/balloonpop", """playsound minecraft:entity.firework_rocket.blast player @a[limit=1] ~ ~ ~ 1 1.4
tellraw @a {"text":"[где-то рядом лопнул шарик]","color":"red","italic":true}
""")
    fn("scare/silhouette", """execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^8 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
execute at @e[tag=horror_penny,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @a[limit=1]
playsound minecraft:entity.enderman.scream player @a ~ ~ ~ 1 0.8
effect give @a[limit=1] minecraft:darkness 1 0 true
schedule function horror:monster/vanish 15t
""")
    fn("monster/final_lightning", """execute store result score #finaltimer horror_var run random value 100..180
execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^10 run summon minecraft:lightning_bolt ~ ~ ~
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1 1
""")

    camp = [
        # костёр и лагерь у спауна
        S(2, 0, 2, "minecraft:campfire"),
        S(1, 0, 2, "minecraft:dark_oak_log[axis=x]"), S(3, 0, 2, "minecraft:dark_oak_log[axis=x]"),
        S(2, 0, 3, "minecraft:dark_oak_log[axis=z]"), S(2, 0, 1, "minecraft:dark_oak_log[axis=z]"),
        S(4, 0, -2, "minecraft:chest"), S(-3, 0, 3, "minecraft:barrel"),
        S(-4, 0, -3, "minecraft:spruce_fence"), S(-4, 1, -3, "minecraft:soul_lantern"),
        S(6, 0, -4, "minecraft:spruce_fence"), S(6, 1, -4, "minecraft:soul_lantern"),
        # хижина
        F(-12, 0, -9, -6, 0, -5, "minecraft:spruce_planks"),
        F(-12, 1, -9, -6, 3, -9, "minecraft:dark_oak_planks"),
        F(-12, 1, -5, -10, 3, -5, "minecraft:dark_oak_planks"), F(-8, 1, -5, -6, 3, -5, "minecraft:dark_oak_planks"),
        F(-12, 1, -9, -12, 3, -5, "minecraft:dark_oak_planks"), F(-6, 1, -9, -6, 3, -5, "minecraft:dark_oak_planks"),
        F(-12, 4, -9, -6, 4, -5, "minecraft:spruce_planks"),
        F(-11, 5, -8, -7, 5, -6, "minecraft:spruce_planks"),
        S(-9, 1, -5, "minecraft:iron_bars"),
        # могилы на западе
        F(-16, 0, 9, -6, 0, 17, "minecraft:podzol"),
    ]
    for gx, gz in [(-15, 10), (-12, 12), (-9, 14), (-14, 16), (-8, 10), (-11, 15)]:
        camp.append(S(gx, 0, gz, "minecraft:cobblestone_wall"))
        camp.append(S(gx, 1, gz, "minecraft:stone_bricks"))
        camp.append(S(gx, 0, gz + 1, "minecraft:cobweb"))
    # повозка у дороги
    camp += [
        F(24, 0, 13, 28, 0, 15, "minecraft:spruce_planks"),
        F(24, 1, 13, 28, 1, 15, "minecraft:dark_oak_planks"),
        S(24, 0, 12, "minecraft:black_wool"), S(28, 0, 12, "minecraft:black_wool"),
        S(24, 0, 16, "minecraft:black_wool"), S(28, 0, 16, "minecraft:black_wool"),
        S(26, 2, 14, "minecraft:chest"),
    ]
    # мёртвые деревья и висячий фонарь у дороги
    for (tx, tz) in [(-18, -14), (20, -20), (85, 20), (-30, 30), (140, -10), (45, 18)]:
        camp.append(F(tx, 0, tz, tx, 5, tz, "minecraft:dark_oak_log"))
        camp.append(F(tx, 4, tz, tx + 2, 4, tz, "minecraft:dark_oak_log"))
        camp.append(F(tx - 2, 5, tz, tx, 5, tz, "minecraft:dark_oak_log"))
        camp.append(S(tx, 6, tz, "minecraft:cobweb"))
    camp.append(S(47, 4, 18, "minecraft:soul_lantern"))
    camp.append(marker(1, 1, -3, "hp1"))
    camp.append("summon minecraft:item ~1 ~1 ~-3 {Tags:[\"hp1_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    camp.append(marker(-12, 2, 12, "hp2"))
    camp.append("summon minecraft:item ~-12 ~2 ~12 {Tags:[\"hp2_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    fn("build/camp_at", "\n".join(camp))
    fn("build/camp", """execute at @e[tag=horror_origin,limit=1] run function horror:build/camp_at
schedule function horror:build/house 1t
""")

    fn("reset", """scoreboard players set @s horror_reset 0
scoreboard players set #chapter horror_var 0
scoreboard players set #balloons horror_var 0
scoreboard players set #mstate horror_var 0
tellraw @s {"text":"Страшные шарики разбросаны заново... (карта не перестраивается, прогресс сброшен)","color":"gold"}
""")

    # ---------------- строительство карты ----------------
    fn("build/start", """scoreboard players set #built horror_var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["horror_origin"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
execute store result score #ox horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[0] 1
execute store result score #oy horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[1] 1
execute store result score #oz horror_var run data get entity @e[tag=horror_origin,limit=1] Pos[2] 1
schedule function horror:build/prep 1t
""")

    # /fill в 1.21.4 не выполняет объём >32768 блоков — режем площадку на полосы
    ground = []
    for gz in range(-45, 76, 60):
        ground.append(F(-70, -3, gz, 160, -2, min(gz + 59, 75), "minecraft:stone_bricks"))
    ground.append(F(-70, -1, -45, 160, -1, 75, "minecraft:dirt"))
    for gz in range(-45, 76, 5):
        ground.append(F(-70, 0, gz, 160, 25, min(gz + 4, 75), "minecraft:air"))
    prep = [
        "difficulty hard",
        "gamerule doDaylightCycle false",
        "gamerule doWeatherCycle false",
        "time set midnight",
        "weather rain",
        *ground,
        # дорожка красных столбиков от спауна к особняку и дальше к цирку
        "execute at @e[tag=horror_origin,limit=1] run function horror:build/path",
        # игрок не выйдет за построенную карту: забор по периметру площадки и граница мира
        F(-68, 1, -43, 158, 3, -43, "minecraft:spruce_fence"),
        F(-68, 1, 73, 158, 3, 73, "minecraft:spruce_fence"),
        F(-68, 1, -43, -68, 3, 73, "minecraft:spruce_fence"),
        F(158, 1, -43, 158, 3, 73, "minecraft:spruce_fence"),
        "worldborder center ~ ~",
        "worldborder set 240",
        # обычных мобов на карте нет: убираем всех ванильных до появления Пеннивайза
        "kill @e[type=minecraft:cow]", "kill @e[type=minecraft:pig]", "kill @e[type=minecraft:sheep]",
        "kill @e[type=minecraft:chicken]", "kill @e[type=minecraft:rabbit]", "kill @e[type=minecraft:goat]",
        "kill @e[type=minecraft:horse]", "kill @e[type=minecraft:donkey]", "kill @e[type=minecraft:bat]",
        "kill @e[type=minecraft:slime]", "kill @e[type=minecraft:spider]", "kill @e[type=minecraft:cave_spider]",
        "kill @e[type=minecraft:skeleton]", "kill @e[type=minecraft:zombie]", "kill @e[type=minecraft:creeper]",
        "kill @e[type=minecraft:enderman]", "kill @e[type=minecraft:witch]", "kill @e[type=minecraft:phantom]",
        "kill @e[type=minecraft:drowned]", "kill @e[type=minecraft:husk]", "kill @e[type=minecraft:stray]",
        # монстр
        "summon minecraft:zombie ~60 ~8 ~0 {Tags:[\"horror_penny\"],CustomName:'{\"text\":\"Пеннивайз\",\"color\":\"red\"}',CustomNameVisible:1b,PersistenceRequired:1b,Invulnerable:1b}",
        "item replace entity @e[tag=horror_penny,limit=1] armor.head with minecraft:white_wool",
        "item replace entity @e[tag=horror_penny,limit=1] armor.chest with minecraft:white_wool",
        "item replace entity @e[tag=horror_penny,limit=1] armor.legs with minecraft:white_wool",
        "item replace entity @e[tag=horror_penny,limit=1] armor.feet with minecraft:black_wool",
        "item replace entity @e[tag=horror_penny,limit=1] weapon.mainhand with minecraft:red_wool",
        "attribute @e[tag=horror_penny,limit=1] minecraft:max_health base set 100",
        "attribute @e[tag=horror_penny,limit=1] minecraft:attack_damage base set 7",
        "attribute @e[tag=horror_penny,limit=1] minecraft:follown_range base set 64" if False else "attribute @e[tag=horror_penny,limit=1] minecraft:follow_range base set 64",
        "attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25",
        marker(60, 7, 0, "hden1"),
        "schedule function horror:build/camp 1t",
    ]
    # prep_at выполняется от маркера-origin (scheduled-функции теряют позицию исполнителя)
    fn("build/prep_at", "\n".join(prep[5:]))
    fn("build/prep", "\n".join(prep[:5]) + "\nexecute at @e[tag=horror_origin,limit=1] run function horror:build/prep_at")

    path_lines = []
    for i in range(1, 11):
        x = i * 6
        z = round(i * 1.0)
        path_lines.append(S(x, 1, z, "minecraft:spruce_fence"))
        path_lines.append(S(x, 2, z, "minecraft:red_wool"))
        if i % 2 == 0:
            path_lines.append(S(x, 1, z + 1, "minecraft:spruce_fence"))
            path_lines.append(S(x, 2, z + 1, "minecraft:soul_lantern"))
    for i in range(1, 9):
        x = 100 + i * 6
        path_lines.append(S(x, 1, 34, "minecraft:spruce_fence"))
        path_lines.append(S(x, 2, 34, "minecraft:red_wool"))
    fn("build/path", "\n".join(path_lines))

    # --- особняк: центр x=60,z=0, размер 31x21 (x45..75, z-10..10) ---
    house = []
    house.append(F(45, 0, -10, 75, 0, 10, "minecraft:spruce_planks"))  # пол 1 этажа
    # стены 1 этажа y1..4 с проёмами: собираем периметр сегментами
    # южная стена z=10, дверь x59..61
    house.append(F(45, 1, 10, 58, 4, 10, "minecraft:spruce_planks"))
    house.append(F(62, 1, 10, 75, 4, 10, "minecraft:spruce_planks"))
    house.append(F(59, 4, 10, 61, 4, 10, "minecraft:spruce_planks"))
    # северная z=-10 окна x52,68 (y2..3)
    house.append(F(45, 1, -10, 75, 4, -10, "minecraft:spruce_planks"))
    for wx in (52, 68):
        house.append(F(wx, 2, -10, wx, 3, -10, "minecraft:air"))
        house.append(S(wx, 2, -10, "minecraft:cobweb"))
    # западная x=45 окна z-5,5
    house.append(F(45, 1, -10, 45, 4, 10, "minecraft:spruce_planks"))
    for wz in (-5, 5):
        house.append(F(45, 2, wz, 45, 3, wz, "minecraft:air"))
    # восточная x=75 большое окно z-2..2 y2..3
    house.append(F(75, 1, -10, 75, 4, 10, "minecraft:spruce_planks"))
    house.append(F(75, 2, -2, 75, 3, 2, "minecraft:air"))
    # угловые столбы
    for cx, cz in [(45, -10), (45, 10), (75, -10), (75, 10)]:
        house.append(F(cx, 1, cz, cx, 9, cz, "minecraft:dark_oak_log"))
    # внутренние перегородки 1 этаж: коридор x58 и x62 (z-9..9), двери-проёмы
    for px in (58, 62):
        house.append(F(px, 1, -9, px, 4, 9, "minecraft:dark_oak_planks"))
        house.append(F(px, 1, -1, px, 3, 1, "minecraft:air"))
    # лестница наверх вдоль восточной стены: 5 ступеней с z=3 (низко) к z=-1 (высоко, выход на пол 2 этажа)
    for k in range(5):
        z = 3 - k
        house.append(F(72, 1, z, 74, 1 + k, z, "minecraft:dark_oak_planks"))
    # пол 2 этажа y5 с проёмом лестницы x72..74, z-2..8
    house.append(F(45, 5, -10, 71, 5, 10, "minecraft:spruce_planks"))
    house.append(F(45, 5, 9, 71, 5, 9, "minecraft:spruce_planks"))
    house.append(F(75, 5, -1, 75, 5, 3, "minecraft:spruce_planks"))
    # стены 2 этажа y6..9
    house += [
        F(45, 6, 10, 75, 9, 10, "minecraft:spruce_planks"),
        F(45, 6, -10, 75, 9, -10, "minecraft:spruce_planks"),
        F(45, 6, -10, 45, 9, 10, "minecraft:spruce_planks"),
        F(75, 6, -10, 75, 9, 10, "minecraft:spruce_planks"),
        F(58, 6, -9, 58, 9, 9, "minecraft:dark_oak_planks"),
        F(58, 6, -1, 58, 8, 1, "minecraft:air"),
        F(52, 7, -10, 52, 8, -10, "minecraft:air"),
        F(68, 7, -10, 68, 8, -10, "minecraft:air"),
        F(45, 7, 5, 45, 8, 5, "minecraft:air"),
        F(45, 7, -5, 45, 8, -5, "minecraft:air"),
    ]
    # крыша ступенями
    for lvl in range(5):
        inset = lvl * 3
        y = 10 + lvl * 2
        house.append(F(45 - inset, y, -10 + inset // 1, 75 + inset, y, 10 - inset, "minecraft:dark_oak_planks")
                     if False else F(45 + inset, y, -10 + inset, 75 - inset, y, 10 - inset, "minecraft:dark_oak_planks"))
    house.append(F(59, 20, -1, 61, 20, 1, "minecraft:spruce_log"))
    house.append(S(60, 21, 0, "minecraft:red_wool"))
    fn("build/house_at", "\n".join(house))

    fn("build/house", """execute at @e[tag=horror_origin,limit=1] run function horror:build/house_at
schedule function horror:build/interior 1t
""")

    interior = []
    # мебель и детали 1 этаж
    interior += [
        S(50, 1, -8, "minecraft:red_bed"), S(50, 1, 8, "minecraft:blue_bed"),
        F(66, 1, -8, 66, 1, -8, "minecraft:crafting_table"),
        S(67, 1, -8, "minecraft:furnace"), S(68, 1, -8, "minecraft:chest"),
        S(50, 1, 0, "minecraft:soul_campfire"),
        S(60, 4, 0, "minecraft:lantern"), S(52, 3, 10, "minecraft:soul_lantern"),
        S(68, 3, 10, "minecraft:soul_lantern"),
        F(46, 1, -9, 46, 1, -9, "minecraft:cobweb"), F(74, 4, 9, 74, 4, 9, "minecraft:cobweb"),
        S(71, 1, 9, "minecraft:barrel"), S(71, 2, 9, "minecraft:barrel"),
        S(49, 1, -9, "minecraft:barrel"),
    ]
    # 2 этаж: ключ в западной комнате, кровати
    interior += [
        S(48, 6, -8, "minecraft:red_bed"), S(48, 6, 8, "minecraft:green_bed"),
        S(70, 6, -8, "minecraft:chest"), S(70, 6, 8, "minecraft:bookshelf"),
        S(60, 9, 0, "minecraft:lantern"),
        F(46, 6, -2, 46, 6, -2, "minecraft:cobweb"),
    ]
    # шахта в канализацию: дыра в полу x70..72 z-8..-6, решётка на y0, лестница
    interior.append(F(70, 0, -8, 72, 0, -6, "minecraft:air"))
    interior.append(F(70, 0, -8, 72, 0, -6, "minecraft:iron_bars"))
    interior.append(marker(50, 7, -6, "hkey"))
    interior.append("summon minecraft:item ~50 ~7 ~-6 {Tags:[\"hkey_item\"],Item:{id:\"minecraft:tripwire_hook\",count:1},PickupDelay:32767}")
    interior.append(marker(71, 1, -7, "hdoor"))
    interior.append(marker(49, 1, -9, "hhide"))
    interior.append(marker(71, 1, 9, "hhide"))
    interior.append(marker(60, 1, 10, "hcp1"))
    interior.append(marker(50, 2, -8, "hp3"))
    interior.append("summon minecraft:item ~50 ~2 ~-8 {Tags:[\"hp3_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    interior.append(marker(70, 7, 8, "hp4"))
    interior.append("summon minecraft:item ~70 ~7 ~8 {Tags:[\"hp4_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    fn("build/interior_at", "\n".join(interior))
    fn("build/interior", """execute at @e[tag=horror_origin,limit=1] run function horror:build/interior_at
schedule function horror:build/sewer 1t
""")

    # --- канализация x30..102, z-31..31, пол y-14, потолок y-7 ---
    sewer = []
    sewer.append(F(30, -14, -31, 102, -14, 31, "minecraft:stone_bricks"))
    sewer.append(F(30, -7, -31, 102, -7, 31, "minecraft:dark_oak_planks"))
    # периметр
    sewer.append(F(30, -13, -31, 102, -8, -31, "minecraft:stone_bricks"))
    sewer.append(F(30, -13, 31, 102, -8, 31, "minecraft:stone_bricks"))
    sewer.append(F(30, -13, -31, 30, -8, 31, "minecraft:stone_bricks"))
    sewer.append(F(102, -13, -31, 102, -8, 31, "minecraft:stone_bricks"))
    # водяной канал по центру
    sewer.append(F(65, -14, -30, 66, -14, 30, "minecraft:water"))
    # лабиринт: сетка 8x7, ячейка 9
    rng = random.Random(13)
    cols, rows, cell = 8, 7, 9
    x0, z0 = 30, -31
    visited = {(0, 0)}
    stack = [(0, 0)]
    passages = set()
    while stack:
        cx, cz = stack[-1]
        nbrs = []
        for dx, dz in [(1, 0), (-1, 0), (0, 1), (0, -1)]:
            nx, nz = cx + dx, cz + dz
            if 0 <= nx < cols and 0 <= nz < rows and (nx, nz) not in visited:
                nbrs.append((nx, nz))
        if not nbrs:
            stack.pop()
            continue
        nx, nz = rng.choice(nbrs)
        passages.add(tuple(sorted([(cx, cz), (nx, nz)])))
        visited.add((nx, nz))
        stack.append((nx, nz))
    # вертикальные стены между колонками
    for i in range(1, cols):
        wx = x0 + cell * i
        for j in range(rows):
            if tuple(sorted([(i - 1, j), (i, j)])) in passages:
                continue
            sewer.append(F(wx, -13, z0 + cell * j, wx, -8, z0 + cell * (j + 1) - 1, "minecraft:stone_bricks"))
    # горизонтальные стены между строками
    for j in range(1, rows):
        wz = z0 + cell * j
        for i in range(cols):
            if tuple(sorted([(i, j - 1), (i, j)])) in passages:
                continue
            sewer.append(F(x0 + cell * i, -13, wz, x0 + cell * (i + 1) - 1, -8, wz, "minecraft:stone_bricks"))
    # шахта от дома (опорная стенка для лестницы на западе шахты)
    sewer.append(F(69, -12, -8, 69, -1, -6, "minecraft:stone_bricks"))
    sewer.append(F(70, -12, -8, 72, -1, -6, "minecraft:air"))
    for yy in range(-12, 0):
        sewer.append(S(70, yy, -7, "minecraft:ladder[facing=east]"))
    # шарики в дальних ячейках
    def cell_center(i, j):
        return (x0 + cell * i + 4, -13, z0 + cell * j + 4)
    balloon_cells = [(0, 0), (7, 0), (0, 6), (7, 6), (3, 3)]
    for n, (i, j) in enumerate(balloon_cells, 1):
        bx, by, bz = cell_center(i, j)
        sewer.append(S(bx, by, bz, "minecraft:spruce_fence"))
        sewer.append(S(bx, by + 1, bz, "minecraft:red_wool"))
        sewer.append(marker(bx, by + 1, bz, f"hb{n}"))
    # страницы дневника в канализации
    for n, (i, j) in enumerate([(1, 1), (6, 6)], start=5):
        bx, by, bz = cell_center(i, j)
        sewer.append(marker(bx, by + 1, bz, f"hp{n}"))
        sewer.append(f"summon minecraft:item ~{bx} ~{by+1} ~{bz} {{Tags:[\"hp{n}_item\"],Item:{{id:\"minecraft:paper\",count:1}},PickupDelay:32767}}")
    # бочки-прятки
    for (i, j) in [(1, 3), (6, 2), (2, 5), (5, 5)]:
        bx, by, bz = cell_center(i, j)
        sewer.append(S(bx, by, bz, "minecraft:barrel"))
        sewer.append(marker(bx, by, bz, "hhide"))
    # логово монстра и свечение
    sewer.append(marker(64, -13, -27, "hden2"))
    sewer.append(S(64, -9, -27, "minecraft:soul_lantern"))
    sewer.append(F(31, -13, -30, 33, -13, -28, "minecraft:cobweb"))
    sewer.append(F(99, -13, 28, 101, -13, 30, "minecraft:cobweb"))
    fn("build/sewer_at", "\n".join(sewer))
    fn("build/sewer", """execute at @e[tag=horror_origin,limit=1] run function horror:build/sewer_at
schedule function horror:build/circus 1t
""")

    # --- ярмарка и цирк: забор x104..154, z8..58; шатёр x118..148, z18..48 ---
    circus = []
    # забор с воротами: запад x104 z33..35 вход, восток x154 z33..35 выход
    circus.append(F(104, 1, 8, 104, 2, 32, "minecraft:spruce_fence"))
    circus.append(F(104, 1, 36, 104, 2, 58, "minecraft:spruce_fence"))
    circus.append(F(154, 1, 8, 154, 2, 32, "minecraft:spruce_fence"))
    circus.append(F(154, 1, 36, 154, 2, 58, "minecraft:spruce_fence"))
    circus.append(F(104, 1, 8, 154, 2, 8, "minecraft:spruce_fence"))
    circus.append(F(104, 1, 58, 154, 2, 58, "minecraft:spruce_fence"))
    # арки ворот из красной шерсти
    circus.append(F(104, 3, 33, 104, 4, 35, "minecraft:red_wool"))
    circus.append(F(154, 3, 33, 154, 4, 35, "minecraft:red_wool"))
    # ларьки
    for (sx, sz) in [(112, 14), (112, 50), (140, 14), (140, 50)]:
        circus.append(F(sx, 1, sz, sx + 4, 3, sz + 4, "minecraft:spruce_planks"))
        circus.append(F(sx - 1, 4, sz - 1, sx + 5, 4, sz + 5, "minecraft:red_wool"))
        circus.append(S(sx + 2, 3, sz + 2, "minecraft:lantern"))
    # пол шатра полосами
    for zz in range(18, 49):
        block = "minecraft:red_wool" if (zz % 2 == 0) else "minecraft:white_wool"
        circus.append(F(118, 0, zz, 148, 0, zz, block))
    # стены шатра полосами сегментами по 3, высота y1..5, входы запад/восток z33..35
    def striped_wall_x(z, segments):
        out = []
        for (ax, bx) in segments:
            x = ax
            k = 0
            while x <= bx:
                block = "minecraft:red_wool" if (k % 2 == 0) else "minecraft:white_wool"
                out.append(F(x, 1, z, min(x + 2, bx), 5, z, block))
                x += 3
                k += 1
        return out
    circus += striped_wall_x(48, [(118, 148)])
    circus += striped_wall_x(18, [(118, 148)])
    # западная и восточная стены с проёмами z33..35: сегменты по z вручную
    for wx, gaps in [(118, [(33, 35)]), (148, [(33, 35)])]:
        z = 18
        k = 0
        while z <= 48:
            if 33 <= z <= 35:
                z = 36
                continue
            block = "minecraft:red_wool" if (k % 2 == 0) else "minecraft:white_wool"
            circus.append(F(wx, 1, z, wx, 5, min(z + 2, 48), block))
            z += 3
            k += 1
    # крыша пирамидой
    for lvl in range(5):
        inset = lvl * 3
        y = 6 + lvl * 2
        circus.append(F(118 + inset, y, 18 + inset, 148 - inset, y, 48 - inset,
                        "minecraft:red_wool" if lvl % 2 == 0 else "minecraft:white_wool"))
    circus.append(F(132, 16, 32, 134, 16, 34, "minecraft:spruce_log"))
    circus.append(S(133, 17, 33, "minecraft:red_wool"))
    # арена и ящики-укрытия внутри
    circus.append(F(128, 1, 28, 138, 1, 38, "minecraft:sand"))
    circus.append(F(128, 1, 38, 138, 1, 38, "minecraft:sand"))
    for (cx, cz) in [(124, 24), (142, 24), (124, 42), (142, 42), (133, 22), (133, 44), (110, 30), (146, 30)]:
        circus.append(F(cx, 1, cz, cx + 1, 2, cz + 1, "minecraft:spruce_planks"))
        circus.append(S(cx, 3, cz, "minecraft:lantern"))
    circus.append(S(120, 1, 20, "minecraft:barrel"))
    circus.append(S(146, 1, 46, "minecraft:barrel"))
    circus.append(marker(120, 1, 20, "hhide"))
    circus.append(marker(146, 1, 46, "hhide"))
    circus.append(marker(114, 1, 53, "hp7"))
    circus.append("summon minecraft:item ~114 ~1 ~53 {Tags:[\"hp7_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    circus.append(marker(133, 2, 33, "hp8"))
    circus.append("summon minecraft:item ~133 ~2 ~33 {Tags:[\"hp8_item\"],Item:{id:\"minecraft:paper\",count:1},PickupDelay:32767}")
    circus.append(marker(106, 1, 34, "hcircus"))
    circus.append(marker(133, 1, 33, "hden3"))
    circus.append(marker(152, 1, 34, "hwin"))
    circus.append(S(154, 5, 34, "minecraft:soul_lantern"))
    fn("build/circus_at", "\n".join(circus))
    fn("build/circus", """execute at @e[tag=horror_origin,limit=1] run function horror:build/circus_at
tellraw @a {"text":"Особняк, канализация и цирк построены. Удачи... он уже знает, что ты здесь.","color":"dark_red","italic":true}
""")

    print(f"OK: хоррор-датапак сгенерирован в {ROOT}")


if __name__ == "__main__":
    main()
