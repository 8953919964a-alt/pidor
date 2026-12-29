summon minecraft:evoker 972 60 -211 {CustomName:'{"text":"Lv6 👑 Хранитель Маяка","color":"red","bold":true}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_boss","e2_boss_mage"],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 1500
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 18
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.26
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.15
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 1500
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 21
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
scoreboard players set #alive_mage e2_state 1
scoreboard players set #t_mage e2_state 300
bossbar set e2_bossbar visible true
bossbar set e2_bossbar name {"text":"Хранитель Маяка","color":"red","bold":true}
bossbar set e2_bossbar players @a[distance=..60]
execute store result bossbar e2_bossbar value run scoreboard players set #v e2_state 100
tellraw @a[distance=..80] {"text":"⚔ Появился босс: Хранитель Маяка (Lv6)","color":"red","bold":true}
playsound minecraft:entity.evoker.ambient master @a[distance=..60] 972 60 -211
