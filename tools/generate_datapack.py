#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Генератор датапака «leafxup_diseases» — реплика мода Disabilities (OddSense),
который Лификсап (leafxup) использовал в видео «МОД НА ЗАБОЛЕВАНИЯ...»:
каждые 10 минут игрок получает случайное заболевание, они накапливаются
и не пропадают после смерти.

Запуск:  python3 tools/generate_datapack.py
Результат пишется в leafxup-diseases/ (готовый к установке датапак).
"""
import json
import os
import shutil

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "leafxup-diseases")
FN = os.path.join(ROOT, "data", "leafxup", "function")
ADV = os.path.join(ROOT, "data", "leafxup", "advancement")

# id, objective, RU name, description, immediate lines (give), undo lines (remove)
DISEASES = [
    ("blind", "d_blind", "Слепота", "вы почти ничего не видите: виден только ближайший блок",
     [], []),
    ("color_blind", "d_color", "Дальтонизм", "мир стал чёрно-белым",
     [], []),
    ("deaf", "d_deaf", "Глухота", "вы больше ничего не слышите",
     [], []),
    ("diabetes", "d_diab", "Диабет", "сладкая еда наносит урон",
     [], []),
    ("schizophrenia", "d_schiz", "Шизофрения", "галлюцинации: фантомные звуки и сообщения",
     ["scoreboard players set @s ld_schiz_cd 3"], []),
    ("mute", "d_mute", "Немота", "вы не можете писать в чат и пользоваться триггерами",
     [], []),
    ("seizures", "d_seiz", "Эпилепсия", "приступы судорог от урона и сильного голода",
     ["scoreboard players set @s ld_seiz_cd 0"], []),
    ("cancer", "d_canc", "Рак", "максимальное здоровье медленно уменьшается",
     ["scoreboard players set @s ld_cancer_stage 0",
      "scoreboard players set @s ld_cancer_t 0"], []),
    ("ocd", "d_ocd", "ОКР", "выполняйте навязчивые задания вовремя, иначе будет больно",
     ["scoreboard players set @s ld_ocd_task 0",
      "scoreboard players set @s ld_ocd_cd 200"], []),
    ("amputated_offhand", "d_off", "Ампутация второй руки",
     "второй руки нет: всё во второй руке сразу пропадает",
     ["item replace entity @s weapon.offhand with air"], []),
    ("amputated_leg", "d_leg", "Ампутация ноги", "ходить почти невозможно — только прыжками",
     [], []),
    ("dyslexia", "d_dyslex", "Дислексия", "текст почти невозможно прочитать",
     [], []),
    ("short", "d_short", "Карликовость", "рост на полблока меньше, радиус взаимодействия уменьшен",
     ["attribute @s minecraft:scale modifier add leafxup:short -0.35 add_value",
      "attribute @s minecraft:entity_interaction_range modifier add leafxup:short -1 add_value",
      "attribute @s minecraft:block_interaction_range modifier add leafxup:short -1.5 add_value"],
     ["attribute @s minecraft:scale modifier remove leafxup:short",
      "attribute @s minecraft:entity_interaction_range modifier remove leafxup:short",
      "attribute @s minecraft:block_interaction_range modifier remove leafxup:short"]),
    ("dementia", "d_dement", "Деменция", "предметы в инвентаре сами перемешиваются",
     ["scoreboard players set @s ld_dement_cd 20"], []),
    ("asthma", "d_asthma", "Астма", "долгий непрерывный спринт вызывает приступ удушья",
     ["scoreboard players set @s ld_breath 10",
      "scoreboard players set @s ld_sprintsec 0"], []),
    ("cerebral_palsy", "d_cp", "ДЦП", "случайные рывки и движения без вашего желания",
     ["scoreboard players set @s ld_cp_cd 5"], []),
    ("narcolepsy", "d_narco", "Нарколепсия", "вы внезапно засыпаете посреди дня",
     ["scoreboard players set @s ld_narco_cd 30"], []),
    ("parkinsons", "d_park", "Болезнь Паркинсона", "прицел постоянно трясётся",
     ["scoreboard players set @s ld_park_t 0"], []),
    ("pollen_allergy", "d_pollen", "Аллергия на пыльцу", "цветы рядом вызывают отравление",
     ["scoreboard players set @s ld_pollen_cd 0"], []),
    ("insomnia", "d_insom", "Бессонница", "вы не можете спать в кровати",
     [], []),
    ("arthritis", "d_arthr", "Артрит", "добыча блоков сильно замедлена",
     [], []),
    ("brittle_bones", "d_bone", "Хрупкие кости", "урон от падения удвоен",
     ["scoreboard players set @s ld_fallmax 0"], []),
    ("adhd", "d_adhd", "СДВГ", "выбранный слот хотбара сам переключается",
     ["scoreboard players set @s ld_adhd_cd 15"], []),
    ("tourettes", "d_tour", "Синдром Туретта", "камера дёргается, и вы случайно что-то говорите в чат",
     ["scoreboard players set @s ld_tour_cd 20"], []),
    ("vertigo", "d_vert", "Головокружение", "мир внезапно начинает крениться и вращаться",
     ["scoreboard players set @s ld_vert_cd 10"], []),
    ("prosopagnosia", "d_prosop", "Прозопагнозия", "все мобы выглядят одинаково",
     [], []),
    ("scoliosis", "d_scolio", "Сколиоз", "экран постоянно перекошен набок",
     [], []),
    ("kleptomania", "d_klepto", "Клептомания", "вы не можете выбрасывать предметы",
     ["scoreboard players set @s ld_klepto_cd 0"], []),
    ("lactose_intolerance", "d_lact", "Непереносимость лактозы", "молоко мгновенно убивает вас",
     [], []),
    ("anosognosia", "d_anos", "Анозогнозия", "вы больше не видите список своих болезней",
     [], []),
]

FLOWERS = [
    "minecraft:poppy", "minecraft:dandelion", "minecraft:blue_orchid",
    "minecraft:allium", "minecraft:azure_bluet", "minecraft:red_tulip",
    "minecraft:orange_tulip", "minecraft:white_tulip", "minecraft:pink_tulip",
    "minecraft:oxeye_daisy", "minecraft:cornflower", "minecraft:lily_of_the_valley",
    "minecraft:sunflower", "minecraft:lilac", "minecraft:rose_bush",
    "minecraft:peony", "minecraft:pitcher_plant", "minecraft:torchflower",
    "minecraft:pink_petals", "minecraft:wildflowers", "minecraft:bee_nest",
    "minecraft:beehive",
]

SWEET = [
    "minecraft:cookie", "minecraft:cake", "minecraft:honey_bottle",
    "minecraft:pumpkin_pie", "minecraft:sweet_berries", "minecraft:melon_slice",
    "minecraft:sugar", "minecraft:golden_apple", "minecraft:enchanted_golden_apple",
    "minecraft:golden_carrot",
]

CANCER_REMOVE = "\n".join(
    f"attribute @s minecraft:max_health modifier remove leafxup:cancer_{i}" for i in range(1, 11)
)


def w(rel, text):
    path = os.path.join(ROOT, rel) if not os.path.isabs(rel) else rel
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text if text.endswith("\n") else text + "\n")


def fn(name, text):
    w(os.path.join(FN, name + ".mcfunction"), text)


def jstr(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def main():
    if os.path.isdir(ROOT):
        shutil.rmtree(ROOT)
    os.makedirs(FN, exist_ok=True)
    os.makedirs(ADV, exist_ok=True)

    # --- pack.mcmeta (формат 61 = 1.21.4; диапазон разрешает грузиться и в новых версиях) ---
    w("pack.mcmeta", jstr({"pack": {
        "pack_format": 61,
        "supported_formats": {"min_inclusive": 61, "max_inclusive": 9999},
        "description": "Leafxup Diseases: каждые 10 минут случайное заболевание (как в видео «МОД НА ЗАБОЛЕВАНИЯ...»)",
    }}))

    w("data/minecraft/tags/function/load.json", jstr({"values": ["leafxup:load"]}))
    w("data/minecraft/tags/function/tick.json", jstr({"values": ["leafxup:tick"]}))

    objectives = "\n".join(f"scoreboard objectives add {obj} dummy" for _, obj, *_ in DISEASES)
    fn("load", f"""# leafxup diseases: инициализация (/reload или вход в мир)
gamerule sendCommandFeedback false
scoreboard objectives add ld_var dummy
scoreboard objectives add ld_time dummy
scoreboard objectives add ld_interval dummy
scoreboard objectives add ld_count dummy
scoreboard objectives add ld_tsec dummy
scoreboard objectives add ld_bar dummy
scoreboard objectives add ld_joined dummy
scoreboard objectives add ld_next trigger
scoreboard objectives add ld_list trigger
scoreboard objectives add ld_reset trigger
scoreboard objectives add ld_pause trigger
scoreboard objectives add ld_upgrade trigger
scoreboard objectives add ld_min1 trigger
scoreboard objectives add ld_min10 trigger
scoreboard objectives add ld_health health
scoreboard objectives add ld_food food
scoreboard objectives add ld_jump_stat minecraft.custom:minecraft.jump
scoreboard objectives add ld_sneak_stat minecraft.custom:minecraft.sneak_time
scoreboard objectives add ld_sprint_stat minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add ld_jump_prev dummy
scoreboard objectives add ld_sneak_prev dummy
scoreboard objectives add ld_sprint_prev dummy
scoreboard objectives add ld_sprintsec dummy
scoreboard objectives add ld_breath dummy
scoreboard objectives add ld_prevhp dummy
scoreboard objectives add ld_tmp dummy
scoreboard objectives add ld_dmg dummy
scoreboard objectives add ld_fallcur dummy
scoreboard objectives add ld_fallmax dummy
scoreboard objectives add ld_seiz_cd dummy
scoreboard objectives add ld_sec_tick dummy
scoreboard objectives add ld_narco_cd dummy
scoreboard objectives add ld_schiz_cd dummy
scoreboard objectives add ld_vert_cd dummy
scoreboard objectives add ld_tour_cd dummy
scoreboard objectives add ld_cp_cd dummy
scoreboard objectives add ld_park_t dummy
scoreboard objectives add ld_adhd_cd dummy
scoreboard objectives add ld_dement_cd dummy
scoreboard objectives add ld_pollen_cd dummy
scoreboard objectives add ld_klepto_cd dummy
scoreboard objectives add ld_cancer_stage dummy
scoreboard objectives add ld_cancer_t dummy
scoreboard objectives add ld_ocd_task dummy
scoreboard objectives add ld_ocd_left dummy
scoreboard objectives add ld_ocd_prog dummy
scoreboard objectives add ld_ocd_time dummy
scoreboard objectives add ld_ocd_cd dummy
scoreboard objectives add ld_sel dummy
{objectives}
scoreboard players set #paused ld_var 0
scoreboard players set #interval ld_var 12000
scoreboard players set #20 ld_var 20
scoreboard players set #60 ld_var 60
scoreboard players set #10000 ld_var 10000
bossbar add leafxup:timer {{"text":"🦠 Следующая болезнь","color":"red","bold":true}}
bossbar set leafxup:timer color red
bossbar set leafxup:timer max 10000
bossbar set leafxup:timer visible true
scoreboard objectives modify ld_count displayname {{"text":"🦠 Болезней из 30","color":"gold","bold":true}}
scoreboard objectives setdisplay sidebar ld_count
scoreboard players enable @a ld_next
scoreboard players enable @a ld_list
scoreboard players enable @a ld_reset
scoreboard players enable @a ld_pause
scoreboard players enable @a ld_upgrade
scoreboard players enable @a ld_min1
scoreboard players enable @a ld_min10
""")

    fn("tick", "execute as @a run function leafxup:tick_player")

    fn("tick_player", """# один тик одного игрока
execute unless score @s ld_joined matches 1 run function leafxup:init_player
execute unless score @s ld_interval matches 1.. run scoreboard players operation @s ld_interval = #interval ld_var
execute unless score @s ld_time matches 0.. run scoreboard players operation @s ld_time = @s ld_interval
execute if score @s ld_next matches 1.. run function leafxup:triggers/next
execute if score @s ld_list matches 1.. run function leafxup:triggers/list
execute if score @s ld_reset matches 1.. run function leafxup:triggers/reset
execute if score @s ld_pause matches 1.. run function leafxup:triggers/pause
execute if score @s ld_upgrade matches 1.. run function leafxup:triggers/upgrade
execute if score @s ld_min1 matches 1.. run function leafxup:triggers/min1
execute if score @s ld_min10 matches 1.. run function leafxup:triggers/min10
scoreboard players enable @s ld_next
scoreboard players enable @s ld_list
scoreboard players enable @s ld_reset
scoreboard players enable @s ld_pause
scoreboard players enable @s ld_upgrade
scoreboard players enable @s ld_min1
scoreboard players enable @s ld_min10
execute unless score #paused ld_var matches 1 run scoreboard players remove @s ld_time 1
execute unless score #paused ld_var matches 1 if score @s ld_time matches ..0 run function leafxup:give_random_and_reset
execute if score @s ld_ocd matches 1 run function leafxup:ocd/tick
execute if score @s ld_seiz_cd matches 1.. run scoreboard players remove @s ld_seiz_cd 1
execute if score @s ld_park matches 1 run function leafxup:effects/park_tick
function leafxup:stats/tick
scoreboard players add @s ld_sec_tick 1
execute if score @s ld_sec_tick matches 20.. run function leafxup:effects/second
""")

    fn("init_player", """scoreboard players set @s ld_joined 1
scoreboard players operation @s ld_interval = #interval ld_var
scoreboard players operation @s ld_time = @s ld_interval
scoreboard players set @s ld_breath 10
scoreboard players set @s ld_cancer_stage 0
scoreboard players operation @s ld_jump_prev = @s ld_jump_stat
scoreboard players operation @s ld_sneak_prev = @s ld_sneak_stat
scoreboard players operation @s ld_sprint_prev = @s ld_sprint_stat
scoreboard players operation @s ld_prevhp = @s ld_health
scoreboard players set @s ld_sprintsec 0
spreadplayers 0 0 0 1 false @s
tellraw @s {"text":"=== МОД НА ЗАБОЛЕВАНИЯ (leafxup) ===","color":"dark_red","bold":true}
tellraw @s {"text":"Каждые 10 минут вы получите случайное заболевание. Болезни накапливаются и не пропадают после смерти — как в видео у Лификсапа.","color":"gray"}
tellraw @s {"text":"Команды (можно без оператора): ","color":"white","extra":[{"text":"[список болезней] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_list"}},{"text":"[следующая болезнь] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_next"}},{"text":"[сброс]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_reset"}}]}
""")

    fn("count", "scoreboard players set @s ld_count 0\n" + "\n".join(
        f"scoreboard players operation @s ld_count += @s {obj}" for _, obj, *_ in DISEASES))

    # give_random: честный ролл без повторов; если уже всё есть — сообщение.
    # Хвостовой повтор: одна попытка ставит #retry=1, если болезнь уже есть,
    # и в самом конце (когда диспетчер уже отработал) зовём попытку ещё раз.
    roll_lines = ["execute store result score #r ld_var run random value 1..30",
                  "scoreboard players set #retry ld_var 0"]
    for i, (_, obj, *_rest) in enumerate(DISEASES, start=1):
        fid = DISEASES[i - 1][0]
        roll_lines.append(f"execute if score #r ld_var matches {i} if score @s {obj} matches 0 run function leafxup:give/{fid}")
        roll_lines.append(f"execute if score #r ld_var matches {i} if score @s {obj} matches 1.. run scoreboard players set #retry ld_var 1")
    roll_lines.append("execute if score #retry ld_var matches 1 run function leafxup:roll")
    fn("roll", "\n".join(roll_lines))
    fn("give_random_and_reset", """execute unless score @s ld_interval matches 1.. run scoreboard players operation @s ld_interval = #interval ld_var
scoreboard players operation @s ld_time = @s ld_interval
function leafxup:give_random
""")
    fn("give_random", """function leafxup:count
execute if score @s ld_count matches 30.. run function leafxup:all_diseases
execute unless score @s ld_count matches 30.. run function leafxup:roll
""")
    fn("all_diseases", """tellraw @s {"text":"У вас теперь ВСЕ 30 заболеваний. Дальше — только хуже.","color":"dark_red","bold":true}
playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 1 1
""")

    # give/<id> и remove/<id>
    for fid, obj, name, desc, immediate, undo in DISEASES:
        imm = ("\n" + "\n".join(immediate)) if immediate else ""
        fn(f"give/{fid}", f"""scoreboard players set @s {obj} 1{imm}
title @s title {{"text":"{name}","color":"dark_red","bold":true}}
title @s subtitle {{"text":"{desc}","color":"red"}}
tellraw @s {{"text":"🦠 У вас развилось заболевание: ","color":"dark_red","bold":true,"extra":[{{"text":"{name}","color":"red","bold":true}},{{"text":" — {desc}","color":"gray","bold":false}}]}}
playsound minecraft:entity.evoker.cast_spell master @s ~ ~ ~ 1 1
function leafxup:count
""")
        und = ("\n" + "\n".join(undo)) if undo else ""
        fn(f"remove/{fid}", f"scoreboard players set @s {obj} 0{und}\nfunction leafxup:count")

    fn("list", """execute if score @s d_anos matches 1 run function leafxup:list_anos
execute unless score @s d_anos matches 1 run function leafxup:list_do
""")
    fn("list_anos", """tellraw @s {"text":"Вам кажется, что вы полностью здоровы. (Анозогнозия скрывает список болезней)","color":"gray","italic":true}
""")
    list_lines = [
        'function leafxup:count',
        'tellraw @s {"score":{"name":"@s","objective":"ld_count"},"color":"gold","extra":[{"text":" болезней из 30:","color":"gold"}]}',
    ]
    for fid, obj, name, desc, *_ in DISEASES:
        list_lines.append(
            f'execute if score @s {obj} matches 1 run tellraw @s {{"text":" • {name} — {desc}","color":"red"}}')
    fn("list_do", "\n".join(list_lines))

    fn("reset_all", """scoreboard players set @s ld_ocd_task 0
""" + "\n".join(f"scoreboard players set @s {obj} 0" for _, obj, *_ in DISEASES) + f"""
{CANCER_REMOVE}
attribute @s minecraft:scale modifier remove leafxup:short
attribute @s minecraft:entity_interaction_range modifier remove leafxup:short
attribute @s minecraft:block_interaction_range modifier remove leafxup:short
function leafxup:effects/clear_effects
scoreboard players set @s ld_cancer_stage 0
scoreboard players set @s ld_breath 10
execute unless score @s ld_interval matches 1.. run scoreboard players operation @s ld_interval = #interval ld_var
scoreboard players operation @s ld_time = @s ld_interval
function leafxup:count
tellraw @s {{"text":"Все заболевания вылечены, таймер запущен заново.","color":"green"}}
""")

    fn("effects/clear_effects", """effect clear @s minecraft:blindness
effect clear @s minecraft:nausea
effect clear @s minecraft:mining_fatigue
effect clear @s minecraft:slowness
effect clear @s minecraft:darkness
effect clear @s minecraft:jump_boost
""")

    # ---- триггеры (команды игрока без оператора) ----
    def trigger(name, body):
        fn(f"triggers/{name}", f"scoreboard players set @s ld_{name if name != 'upgrade' else 'upgrade'} 0\n" + body)

    # имена объективов триггеров не совпадают 1-в-1 с именами функций — пишем вручную
    fn("triggers/next", """scoreboard players set @s ld_next 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:give_random_and_reset
""")
    fn("triggers/list", """scoreboard players set @s ld_list 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:list
""")
    fn("triggers/reset", """scoreboard players set @s ld_reset 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:reset_all
""")
    fn("triggers/pause", """scoreboard players set @s ld_pause 0
scoreboard players operation #was ld_var = #paused ld_var
execute if score #was ld_var matches 0 run scoreboard players set #paused ld_var 1
execute if score #was ld_var matches 1 run scoreboard players set #paused ld_var 0
execute if score #paused ld_var matches 1 run tellraw @s {"text":"Таймер болезней поставлен на паузу (для всех).","color":"gold"}
execute if score #paused ld_var matches 0 run tellraw @s {"text":"Таймер болезней запущен.","color":"green"}
""")
    fn("triggers/min1", """scoreboard players set @s ld_min1 0
scoreboard players set @s ld_interval 1200
scoreboard players set @s ld_time 1200
tellraw @s {"text":"Следующая болезнь — через 1 минуту (короткий режим, как в шортсах).","color":"gold"}
""")
    fn("triggers/min10", """scoreboard players set @s ld_min10 0
scoreboard players set @s ld_interval 12000
scoreboard players set @s ld_time 12000
tellraw @s {"text":"Следующая болезнь — через 10 минут (как в видео Лификсапа).","color":"gold"}
""")
    fn("triggers/upgrade", """scoreboard players set @s ld_upgrade 0
execute if score @s d_mute matches 1 run tellraw @s {"text":"Немота: вы не можете писать команды в чат.","color":"red"}
execute unless score @s d_mute matches 1 run function leafxup:upgrader/roll
""")

    # админские функции интервала (для всех игроков)
    fn("admin/set_interval_10min", """scoreboard players set #interval ld_var 12000
scoreboard players operation @a ld_interval = #interval ld_var
tellraw @a {"text":"Интервал болезней: 10 минут.","color":"gold"}
""")
    fn("admin/set_interval_1min", """scoreboard players set #interval ld_var 1200
scoreboard players operation @a ld_interval = #interval ld_var
tellraw @a {"text":"Интервал болезней: 1 минута.","color":"gold"}
""")
    fn("admin/clear_all", "execute as @a run function leafxup:reset_all")

    # ---- stats/tick: прыжки, присед, спринт, падение, урон ----
    fn("stats/tick", """execute store result score @s ld_tmp run data get entity @s FallDistance 10
execute if score @s ld_tmp matches 1.. if score @s ld_tmp > @s ld_fallmax ld_var run scoreboard players operation @s ld_fallmax = @s ld_tmp
scoreboard players operation @s ld_tmp = @s ld_health
scoreboard players operation @s ld_tmp -= @s ld_prevhp
execute if score @s ld_tmp matches ..-1 run function leafxup:events/on_damage
scoreboard players operation @s ld_prevhp = @s ld_health
scoreboard players operation @s ld_tmp = @s ld_jump_stat
scoreboard players operation @s ld_tmp -= @s ld_jump_prev
scoreboard players operation @s ld_jump_prev = @s ld_jump_stat
execute if score @s ld_tmp matches 1.. if score @s ld_ocd_task matches 1 run function leafxup:ocd/on_jump
scoreboard players operation @s ld_tmp = @s ld_sneak_stat
scoreboard players operation @s ld_tmp -= @s ld_sneak_prev
scoreboard players operation @s ld_sneak_prev = @s ld_sneak_stat
execute if score @s ld_tmp matches 1.. if score @s ld_ocd_task matches 2 run function leafxup:ocd/on_sneak
scoreboard players operation @s ld_tmp = @s ld_sprint_stat
scoreboard players operation @s ld_tmp -= @s ld_sprint_prev
scoreboard players operation @s ld_sprint_prev = @s ld_sprint_stat
execute if score @s ld_tmp matches 1.. run scoreboard players operation @s ld_sprintsec += @s ld_tmp
""")

    fn("events/on_damage", """scoreboard players operation @s ld_tmp *= #-1 ld_var
scoreboard players operation @s ld_dmg = @s ld_tmp
execute if score @s d_bone matches 1 if score @s ld_fallmax matches 30.. run function leafxup:events/brittle
execute if score @s d_bone matches 1 run scoreboard players set @s ld_fallmax 0
execute store result score #r ld_var run random value 1..5
execute if score #r ld_var matches 1 if score @s d_seiz matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
execute if score @s ld_food matches ..6 if score @s d_seiz matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
""")
    # #-1 нужен для превращения отрицательной дельты в положительный урон
    load_extra = "scoreboard players set #-1 ld_var -1\n"
    with open(os.path.join(FN, "load.mcfunction"), "a", encoding="utf-8") as f:
        f.write(load_extra)

    fn("events/brittle", """scoreboard players set @s ld_fallmax 0
execute store result storage leafxup:tmp amt int 1 run scoreboard players get @s ld_dmg
tellraw @s {"text":"Хрупкие кости: урон от падения удвоен!","color":"red"}
function leafxup:damage_macro with storage leafxup:tmp
""")
    fn("damage_macro", "# $(amt) урона магией\n# $(amt)\ndamage @s $(amt) minecraft:magic")
    fn("damage_macro_fall", "# $(amt)\ndamage @s $(amt) minecraft:fall")
    fn("bossbar_macro", "# $(v)\nbossbar set leafxup:timer value $(v)")

    fn("effects/seizure", """scoreboard players set @s ld_seiz_cd 200
effect give @s minecraft:nausea 6 0 true
effect give @s minecraft:blindness 4 0 true
effect give @s minecraft:slowness 6 5 true
tellraw @s {"text":"⚡ Судорожный приступ!","color":"dark_red","bold":true}
playsound minecraft:entity.lightning_bolt.thunder player @s ~ ~ ~ 0.5 1.5
damage @s 1 minecraft:magic
""")

    # ---- еда / сон (адвансменты) ----
    adv = lambda name, obj: w(f"data/leafxup/advancement/{name}.json", jstr(obj))
    adv("eat_sweet", {"criteria": {"a": {"trigger": "minecraft:consume_item",
        "conditions": {"item": {"items": SWEET}}}}, "rewards": {"function": "leafxup:events/eat_sweet"}})
    adv("eat_milk", {"criteria": {"a": {"trigger": "minecraft:consume_item",
        "conditions": {"item": {"items": ["minecraft:milk_bucket"]}}}}, "rewards": {"function": "leafxup:events/eat_milk"}})
    adv("slept", {"criteria": {"a": {"trigger": "minecraft:slept_in_bed"}},
        "rewards": {"function": "leafxup:events/slept"}})
    adv("ocd_break", {"criteria": {"a": {"trigger": "minecraft:player_broken_block"}},
        "rewards": {"function": "leafxup:ocd/on_break"}})
    adv("ocd_place", {"criteria": {"a": {"trigger": "minecraft:placed_block"}},
        "rewards": {"function": "leafxup:ocd/on_place"}})

    fn("events/eat_sweet", """advancement revoke @s only leafxup:eat_sweet
execute if score @s d_diab matches 1 run function leafxup:events/diabetes_damage
""")
    fn("events/diabetes_damage", """tellraw @s {"text":"Диабет: сладкое бьёт по здоровью!","color":"red"}
damage @s 4 minecraft:magic
""")
    fn("events/eat_milk", """advancement revoke @s only leafxup:eat_milk
execute if score @s d_lact matches 1 run function leafxup:events/lactose_kill
""")
    fn("events/lactose_kill", """tellraw @s {"text":"Непереносимость лактозы: молоко оказалось смертельным.","color":"dark_red","bold":true}
kill @s
""")
    fn("events/slept", """advancement revoke @s only leafxup:slept
execute if score @s d_insom matches 1 run function leafxup:events/insomnia_wake
""")
    fn("events/insomnia_wake", """teleport @s ~ ~1 ~
tellraw @s {"text":"Бессонница: вы не можете спать. Сон не засчитывается.","color":"red"}
""")

    # ---- ОКР ----
    fn("ocd/tick", """execute if score @s ld_ocd_task matches 1.. run scoreboard players remove @s ld_ocd_time 1
execute if score @s ld_ocd_task matches 1.. if score @s ld_ocd_time matches ..0 run function leafxup:ocd/fail
execute if score @s ld_ocd_task matches 0 if score @s ld_ocd_cd matches 1.. run scoreboard players remove @s ld_ocd_cd 1
execute if score @s ld_ocd_task matches 0 if score @s ld_ocd_cd matches ..0 run function leafxup:ocd/assign
""")
    fn("ocd/assign", """execute store result score @s ld_ocd_task run random value 1..4
scoreboard players set @s ld_ocd_time 300
scoreboard players set @s ld_ocd_prog 0
execute if score @s ld_ocd_task matches 1 run function leafxup:ocd/task_jump
execute if score @s ld_ocd_task matches 2 run function leafxup:ocd/task_sneak
execute if score @s ld_ocd_task matches 3 run function leafxup:ocd/task_break
execute if score @s ld_ocd_task matches 4 run function leafxup:ocd/task_place
""")
    fn("ocd/task_jump", """execute store result score @s ld_ocd_left run random value 3..6
tellraw @s {"text":"ОКР: прыгни несколько раз! (успей за 15 секунд, иначе будет урон)","color":"gold"}
title @s subtitle {"text":"ОКР: прыгай!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
""")
    fn("ocd/task_sneak", """scoreboard players set @s ld_ocd_left 60
tellraw @s {"text":"ОКР: присядь (Shift) в сумме на 3 секунды за 15 секунд!","color":"gold"}
title @s subtitle {"text":"ОКР: присядь и держи!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
""")
    fn("ocd/task_break", """execute store result score @s ld_ocd_left run random value 1..3
tellraw @s {"text":"ОКР: сломай несколько блоков!","color":"gold"}
title @s subtitle {"text":"ОКР: сломай блоки!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
""")
    fn("ocd/task_place", """execute store result score @s ld_ocd_left run random value 3..7
tellraw @s {"text":"ОКР: поставь несколько блоков!","color":"gold"}
title @s subtitle {"text":"ОКР: ставь блоки!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
""")
    fn("ocd/on_jump", """scoreboard players operation @s ld_ocd_left -= @s ld_tmp
execute if score @s ld_ocd_left matches 1.. run tellraw @s {"text":"ОКР: осталось прыжков — ","color":"gray","extra":[{"score":{"name":"@s","objective":"ld_ocd_left"},"color":"gold"}]}
execute if score @s ld_ocd_left matches ..0 run function leafxup:ocd/success
""")
    fn("ocd/on_sneak", """scoreboard players operation @s ld_ocd_prog += @s ld_tmp
execute if score @s ld_ocd_prog matches 60.. run function leafxup:ocd/success
""")

    def ocd_block(name, task, verb):
        fn(f"ocd/{name}", f"""advancement revoke @s only leafxup:ocd_{'break' if name == 'on_break' else 'place'}
execute if score @s ld_ocd_task matches {task} run function leafxup:ocd/block_progress
""")

    ocd_block("on_break", 3, "сломай")
    ocd_block("on_place", 4, "поставь")
    fn("ocd/block_progress", """scoreboard players remove @s ld_ocd_left 1
execute if score @s ld_ocd_left matches 1.. run tellraw @s {"text":"ОКР: осталось — ","color":"gray","extra":[{"score":{"name":"@s","objective":"ld_ocd_left"},"color":"gold"}]}
execute if score @s ld_ocd_left matches ..0 run function leafxup:ocd/success
""")
    fn("ocd/success", """scoreboard players set @s ld_ocd_task 0
execute store result score @s ld_ocd_cd run random value 600..1200
tellraw @s {"text":"ОКР выполнено. Отпустило... до следующего раза.","color":"green"}
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.2
""")
    fn("ocd/fail", """scoreboard players set @s ld_ocd_task 0
execute store result score @s ld_ocd_cd run random value 600..1200
tellraw @s {"text":"ОКР НЕ выполнено вовремя!","color":"dark_red","bold":true}
damage @s 4 minecraft:magic
""")

    # ---- эффекты по секундам ----
    cd_dec = "\n".join(
        f"execute if score @s {cd} matches 1.. run scoreboard players remove @s {cd} 1"
        for cd in ["ld_narco_cd", "ld_schiz_cd", "ld_vert_cd", "ld_tour_cd", "ld_cp_cd",
                   "ld_adhd_cd", "ld_dement_cd", "ld_pollen_cd", "ld_klepto_cd"])

    pollen_lines = []
    for dx in (-1, 0, 1):
        for dz in (-1, 0, 1):
            for dy in (0, 1):
                for fl in FLOWERS:
                    pollen_lines.append(
                        f"execute if block ~{dx} ~{dy} ~{dz} {fl} run effect give @s minecraft:poison 3 0 true")
    fn("effects/pollen", "\n".join(pollen_lines))

    fn("effects/second", f"""scoreboard players set @s ld_sec_tick 0
function leafxup:count
scoreboard players operation @s ld_tsec = @s ld_time
scoreboard players operation @s ld_tsec /= #20 ld_var
scoreboard players operation @s ld_bar = @s ld_time
scoreboard players operation @s ld_bar *= #10000 ld_var
execute if score @s ld_interval matches 1.. run scoreboard players operation @s ld_bar /= @s ld_interval
bossbar set leafxup:timer players @a
execute store result storage leafxup:tmp v int 1 run scoreboard players get @s ld_bar
function leafxup:bossbar_macro with storage leafxup:tmp
execute unless score @s d_anos matches 1 run title @s actionbar {{"text":"🦠 Болезней: ","color":"red","extra":[{{"score":{{"name":"@s","objective":"ld_count"}},"color":"gold"}},{{"text":"/30 | Следующая болезнь через ","color":"white"}},{{"score":{{"name":"@s","objective":"ld_tsec"}},"color":"gold"}},{{"text":" сек","color":"white"}}]}}
execute if score @s d_blind matches 1 run effect give @s minecraft:blindness 2 0 true
execute if score @s d_arthr matches 1 run effect give @s minecraft:mining_fatigue 2 0 true
execute if score @s d_scolio matches 1 run effect give @s minecraft:nausea 2 0 true
execute if score @s d_leg matches 1 run effect give @s minecraft:slowness 2 4 true
execute if score @s d_leg matches 1 run effect give @s minecraft:jump_boost 2 1 true
execute if score @s d_off matches 1 run item replace entity @s weapon.offhand with air
{cd_dec}
execute if score @s d_canc matches 1 run function leafxup:effects/cancer_tick
execute if score @s d_asthma matches 1 run function leafxup:effects/asthma_tick
execute if score @s d_pollen matches 1 run function leafxup:effects/pollen_tick
execute store result score #r ld_var run random value 1..90
execute if score #r ld_var matches 1 if score @s d_narco matches 1 if score @s ld_narco_cd matches ..0 run function leafxup:effects/narcolepsy
execute store result score #r ld_var run random value 1..25
execute if score #r ld_var matches 1 if score @s d_schiz matches 1 if score @s ld_schiz_cd matches ..0 run function leafxup:effects/schiz_event
execute store result score #r ld_var run random value 1..40
execute if score #r ld_var matches 1 if score @s d_vert matches 1 if score @s ld_vert_cd matches ..0 run function leafxup:effects/vertigo
execute store result score #r ld_var run random value 1..3
execute if score #r ld_var matches 1 if score @s d_cp matches 1 if score @s ld_cp_cd matches ..0 run function leafxup:effects/cp_event
execute store result score #r ld_var run random value 1..60
execute if score #r ld_var matches 1 if score @s d_tour matches 1 if score @s ld_tour_cd matches ..0 run function leafxup:effects/tour_event
execute if score @s d_adhd matches 1 if score @s ld_adhd_cd matches ..0 run function leafxup:effects/adhd_event
execute if score @s d_dement matches 1 if score @s ld_dement_cd matches ..0 run function leafxup:effects/dementia_event
execute if score @s d_klepto matches 1 run function leafxup:effects/klepto_tick
execute if score @s d_seiz matches 1 if score @s ld_food matches ..6 run function leafxup:effects/seizure_check
""")

    fn("effects/seizure_check", """execute store result score #r ld_var run random value 1..120
execute if score #r ld_var matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
""")
    fn("effects/narcolepsy", """execute store result score @s ld_narco_cd run random value 45..90
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:darkness 5 0 true
effect give @s minecraft:slowness 5 10 true
effect give @s minecraft:nausea 4 0 true
tellraw @s {"text":"💤 Вы внезапно заснули на ходу...","color":"gray","italic":true}
""")
    schiz_lines = [
        'playsound minecraft:entity.creeper.prime master @s ~3 ~ ~ 2 1',
        'playsound minecraft:entity.zombie.ambient master @s ~-3 ~ ~ 1 0.8',
        'playsound minecraft:entity.zombie.step master @s ~ ~ ~ 2 1',
        'tellraw @s {"text":"<Steve> Эй, ты чего замер?","color":"gray","italic":true}',
        'tellraw @s {"text":"<Alex> Я у тебя за спиной.","color":"gray","italic":true}',
        'playsound minecraft:entity.skeleton.ambient master @s ~ ~ ~2 1 1.2',
    ]
    schiz_dispatch = ["execute store result score @s ld_schiz_cd run random value 8..20",
                      "tellraw @s {\"text\":\"В голове что-то шепчет... (галлюцинация)\",\"color\":\"dark_purple\",\"italic\":true}"]
    for i, line in enumerate(schiz_lines, start=1):
        schiz_dispatch.append(f"execute store result score #r ld_var run random value 1..6" if i == 1 else "")
        schiz_dispatch.append(f"execute if score #r ld_var matches {i} run {line}")
    fn("effects/schiz_event", "\n".join(x for x in schiz_dispatch if x))
    fn("effects/vertigo", """execute store result score @s ld_vert_cd run random value 30..60
effect give @s minecraft:nausea 10 0 true
teleport @s ~ ~ ~ ~30 ~
tellraw @s {"text":"Мир поплыл... головокружение.","color":"gray","italic":true}
""")
    fn("effects/cp_event", """execute store result score @s ld_cp_cd run random value 3..8
execute store result score #r ld_var run random value 1..4
execute if score #r ld_var matches 1 run teleport @s ~0.5 ~ ~0.2 ~
execute if score #r ld_var matches 2 run teleport @s ~-0.5 ~ ~-0.2 ~
execute if score #r ld_var matches 3 run teleport @s ~0.2 ~0.4 ~
execute if score #r ld_var matches 4 run teleport @s ~-0.2 ~ ~0.5 ~
tellraw @s {"text":"Тело дёрнулось само по себе...","color":"gray","italic":true}
""")
    tour_phrases = [
        "ой", "да кто это вообще придумал?!", "КРИПЕР СЗАДИ! (нет)", "почему я говорю это вслух",
        "только не ещё одна болезнь", "Вишня! (вы не знаете почему)", "стоп. что я только что сказал",
        "это всё ОКР виновато, честно",
    ]
    tour_lines = ["execute store result score @s ld_tour_cd run random value 25..50",
                  "execute store result score #r ld_var run random value 1..8",
                  "teleport @s ~ ~ ~ ~90 ~"]
    for i, ph in enumerate(tour_phrases, start=1):
        tour_lines.append(f'execute if score #r ld_var matches {i} run tellraw @s {{"text":"Вы случайно сказали в чат: {ph}","color":"yellow","italic":true}}')
    fn("effects/tour_event", "\n".join(tour_lines))

    fn("effects/adhd_event", """execute store result score @s ld_adhd_cd run random value 15..35
execute store result score #r ld_var run random value 0..8
execute store result entity @s SelectedItemSlot int 1 run scoreboard players get #r ld_var
tellraw @s {"text":"СДВГ: слот хотбара переключился сам.","color":"gray","italic":true}
""")
    fn("effects/park_tick", """scoreboard players add @s ld_park_t 1
execute if score @s ld_park_t matches 4.. run function leafxup:effects/park_jitter
execute if score @s ld_park_t matches 4.. run scoreboard players set @s ld_park_t 0
""")
    fn("effects/park_jitter", """execute store result score #r ld_var run random value 1..4
execute if score #r ld_var matches 1 run teleport @s ~ ~ ~ ~4 ~2
execute if score #r ld_var matches 2 run teleport @s ~ ~ ~ ~-4 ~-2
execute if score #r ld_var matches 3 run teleport @s ~ ~ ~ ~3 ~-3
execute if score #r ld_var matches 4 run teleport @s ~ ~ ~ ~-3 ~3
""")

    fn("effects/cancer_tick", """scoreboard players add @s ld_cancer_t 1
execute if score @s ld_cancer_t matches 60.. run function leafxup:effects/cancer_stage_up
""")
    fn("effects/cancer_stage_up", """scoreboard players set @s ld_cancer_t 0
execute if score @s ld_cancer_stage matches ..9 run scoreboard players add @s ld_cancer_stage 1
function leafxup:effects/cancer_apply
""")
    cancer_apply = [CANCER_REMOVE]
    for i in range(1, 11):
        cancer_apply.append(f"execute if score @s ld_cancer_stage matches {i} run attribute @s minecraft:max_health modifier add leafxup:cancer_{i} {-i} add_value")
    cancer_apply.append('tellraw @s {"text":"Рак прогрессирует: максимальное здоровье уменьшилось.","color":"dark_red"}')
    fn("effects/cancer_apply", "\n".join(cancer_apply))

    fn("effects/asthma_tick", """execute if score @s ld_sprintsec matches 200.. run scoreboard players remove @s ld_breath 2
execute unless score @s ld_sprintsec matches 200.. if score @s ld_breath matches ..9 run scoreboard players add @s ld_breath 2
scoreboard players set @s ld_sprintsec 0
execute if score @s ld_breath matches ..0 run function leafxup:effects/asthma_attack
""")
    fn("effects/asthma_attack", """scoreboard players set @s ld_breath 6
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:nausea 5 0 true
effect give @s minecraft:slowness 5 4 true
tellraw @s {"text":"Астма: вы задыхаетесь! Остановитесь и отдышитесь.","color":"red"}
playsound minecraft:entity.player.breathe master @s ~ ~ ~ 1 0.7
damage @s 1 minecraft:magic
""")
    fn("effects/pollen_tick", """execute if score @s ld_pollen_cd matches ..0 run tellraw @s {"text":"Аллергия на пыльцу: глаза слезятся, трудно дышать...","color":"red"}
execute if score @s ld_pollen_cd matches ..0 run scoreboard players set @s ld_pollen_cd 20
function leafxup:effects/pollen
""")

    # деменция: макрос-свап двух слотов через временный предмет
    fn("effects/dementia_event", """execute store result score @s ld_sel run data get entity @s SelectedItemSlot
execute store result score #r ld_var run random value 0..8
execute if score @s ld_sel matches 0 if score #r ld_var matches 0 run scoreboard players set #r ld_var 1
execute if score @s ld_sel matches 1 if score #r ld_var matches 1 run scoreboard players set #r ld_var 2
execute if score @s ld_sel matches 2 if score #r ld_var matches 2 run scoreboard players set #r ld_var 3
execute if score @s ld_sel matches 3 if score #r ld_var matches 3 run scoreboard players set #r ld_var 4
execute if score @s ld_sel matches 4 if score #r ld_var matches 4 run scoreboard players set #r ld_var 5
execute if score @s ld_sel matches 5 if score #r ld_var matches 5 run scoreboard players set #r ld_var 6
execute if score @s ld_sel matches 6 if score #r ld_var matches 6 run scoreboard players set #r ld_var 7
execute if score @s ld_sel matches 7 if score #r ld_var matches 7 run scoreboard players set #r ld_var 8
execute if score @s ld_sel matches 8 if score #r ld_var matches 8 run scoreboard players set #r ld_var 0
execute if data entity @s SelectedItem.id run function leafxup:effects/dementia_do
execute unless data entity @s SelectedItem.id run scoreboard players set @s ld_dement_cd 10
""")
    fn("effects/dementia_do", """execute store result storage leafxup:tmp a int 1 run scoreboard players get @s ld_sel
execute store result storage leafxup:tmp b int 1 run scoreboard players get #r ld_var
function leafxup:effects/dementia_swap with storage leafxup:tmp
execute store result score @s ld_dement_cd run random value 45..90
tellraw @s {"text":"Деменция: предметы в инвентаре перемешались...","color":"gray","italic":true}
""")
    fn("effects/dementia_swap", """# свап слотов $(a) и $(b)
summon minecraft:item ~ ~-3 ~ {Tags:["ld_tmp"],Item:{id:"minecraft:stone",count:1},PickupDelay:32767,Invulnerable:1b}
item replace entity @e[type=minecraft:item,tag=ld_tmp,limit=1,sort=nearest] weapon.mainhand with entity @s inventory.$(a)
item replace entity @s inventory.$(a) with entity @s inventory.$(b)
item replace entity @s inventory.$(b) with entity @e[type=minecraft:item,tag=ld_tmp,limit=1,sort=nearest] weapon.mainhand
kill @e[type=minecraft:item,tag=ld_tmp]
""")

    fn("effects/klepto_tick", """execute if entity @e[type=minecraft:item,distance=..1.5] run function leafxup:effects/klepto_do
""")
    fn("effects/klepto_do", """execute if score @s ld_klepto_cd matches ..0 run tellraw @s {"text":"Клептомания: вы не можете выбрасывать предметы!","color":"red"}
execute if score @s ld_klepto_cd matches ..0 run scoreboard players set @s ld_klepto_cd 20
execute as @e[type=minecraft:item,distance=..1.5] run function leafxup:effects/klepto_item
""")
    fn("effects/klepto_item", """execute store result score #age ld_var run data get entity @s Age
execute if score #age ld_var matches ..40 run kill @s
""")

    # ---- Апгрейдер (бонус как в видео: ставка предметом) ----
    fn("upgrader/roll", """execute if data entity @s SelectedItem.id run function leafxup:upgrader/do_roll
execute unless data entity @s SelectedItem.id run tellraw @s {"text":"Апгрейдер: сначала возьми в руку предмет для ставки.","color":"red"}
""")
    chance_table = [
        ("minecraft:poppy", 85), ("minecraft:dandelion", 85), ("minecraft:sweet_berries", 85),
        ("minecraft:cobblestone", 80), ("minecraft:oak_log", 65), ("minecraft:bread", 60),
        ("minecraft:cooked_beef", 55), ("minecraft:iron_ingot", 35), ("minecraft:ender_eye", 30),
        ("minecraft:emerald", 30), ("minecraft:golden_apple", 25), ("minecraft:iron_pickaxe", 25),
        ("minecraft:diamond", 20), ("minecraft:diamond_pickaxe", 14), ("minecraft:diamond_sword", 13),
        ("minecraft:dragon_egg", 50), ("minecraft:netherite_ingot", 8),
    ]
    chance_lines = ["scoreboard players set #chance ld_var 50"]
    for item, ch in chance_table:
        chance_lines.append(
            f'execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={{Item:{{id:"{item}"}}}} run scoreboard players set #chance ld_var {ch}')
    fn("upgrader/do_roll", f"""summon minecraft:item ~ ~-3 ~ {{Tags:["ld_upg"],Item:{{id:"minecraft:stone",count:1}},PickupDelay:32767,Invulnerable:1b}}
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item set from entity @s SelectedItem
execute store result score #cnt ld_var run data get entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count
{chr(10).join(chance_lines)}
execute store result score #r ld_var run random value 1..100
execute if score #r ld_var <= #chance ld_var run function leafxup:upgrader/win
execute unless score #r ld_var <= #chance ld_var run function leafxup:upgrader/lose
""")
    fn("upgrader/win", """execute if score #cnt ld_var matches 1 run function leafxup:upgrader/win_single
execute if score #cnt ld_var matches 2.. run function leafxup:upgrader/win_stack
""")
    fn("upgrader/win_single", """item replace entity @s weapon.mainhand with air
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count set value 2
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] PickupDelay set value 0
teleport @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] ~ ~0.5 ~
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Tags set value []
tellraw @s {"text":"Апгрейдер: ВЫИГРЫШ! Из одного предмета получилось два.","color":"green"}
""")
    fn("upgrader/win_stack", """scoreboard players operation #cntm1 ld_var = #cnt ld_var
scoreboard players remove #cntm1 ld_var 1
execute store result entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count int 1 run scoreboard players get #cntm1 ld_var
item replace entity @s weapon.mainhand with entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] weapon.mainhand
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count set value 2
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] PickupDelay set value 0
teleport @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] ~ ~0.5 ~
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Tags set value []
tellraw @s {"text":"Апгрейдер: ВЫИГРЫШ! Ставка удвоила один предмет.","color":"green"}
""")
    # сообщение выигрыша без шанса в тексте (шанс виден в do_roll) — оставляем коротким
    fn("upgrader/lose", """scoreboard players operation #cntm1 ld_var = #cnt ld_var
scoreboard players remove #cntm1 ld_var 1
execute store result entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count int 1 run scoreboard players get #cntm1 ld_var
execute if score #cntm1 ld_var matches 1.. run item replace entity @s weapon.mainhand with entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] weapon.mainhand
execute unless score #cntm1 ld_var matches 1.. run item replace entity @s weapon.mainhand with air
kill @e[type=minecraft:item,tag=ld_upg]
tellraw @s {"text":"Апгрейдер: ставка проиграла и исчезла...","color":"red"}
""")

    print(f"OK: датапак сгенерирован в {ROOT}")


if __name__ == "__main__":
    main()
