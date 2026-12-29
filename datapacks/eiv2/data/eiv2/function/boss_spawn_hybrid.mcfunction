summon minecraft:vindicator 910 52 -28 {CustomName:'{"text":"Lv7 👑 Страж Карьера","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_hybrid"],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 1500
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 9
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.3
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 1500
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 22
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 7
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
scoreboard players set #alive_hybrid e2_state 1
scoreboard players set #t_hybrid e2_state 300
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Страж Карьера","color":"red","bold":true}
bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
tellraw @a[distance=..80] {"text":"⚔ Появился босс: Страж Карьера (Lv7)","color":"red","bold":true}
playsound minecraft:entity.vindicator.ambient master @a[distance=..60] 910 52 -28
