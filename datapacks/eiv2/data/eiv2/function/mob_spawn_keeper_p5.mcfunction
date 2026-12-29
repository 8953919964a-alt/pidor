summon minecraft:witch 978 60 -210 {CustomName:'{"text":"Lv5 ⭐ Страж маяка","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite"],HandItems:[{id:"minecraft:splash_potion",Count:1b},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 120
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.24
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 120
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 8
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 5
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
