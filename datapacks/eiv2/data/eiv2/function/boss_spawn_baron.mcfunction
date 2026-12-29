summon minecraft:wither 1091 71 322 {CustomName:'{"text":"Lv10 👑 Хозяйка Глубин","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_baron"],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 3300
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 10
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 10
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.32
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 3300
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 24
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 10
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
scoreboard players set #alive_baron e2_state 1
scoreboard players set #t_baron e2_state 600
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Хозяйка Глубин","color":"red","bold":true}
bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
tellraw @a[distance=..80] {"text":"⚔ Появился босс: Хозяйка Глубин (Lv10)","color":"red","bold":true}
playsound minecraft:entity.wither.ambient master @a[distance=..60] 1091 71 322
