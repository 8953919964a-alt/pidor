summon minecraft:warden 1010 75 265 {CustomName:'{"text":"Lv12 👑 Архаэль, Утопший Бог","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_raid"],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 8250
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 12
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 12
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.3
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 8250
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 25
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 12
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
scoreboard players set #alive_raid e2_state 1
scoreboard players set #t_raid e2_state 1200
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Архаэль, Утопший Бог","color":"red","bold":true}
bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
tellraw @a[distance=..80] {"text":"⚔ Появился босс: Архаэль, Утопший Бог (Lv12)","color":"red","bold":true}
playsound minecraft:entity.warden.ambient master @a[distance=..60] 1010 75 265
