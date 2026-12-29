summon minecraft:piglin_brute 1043 66 48 {CustomName:'{"text":"Lv3 Дикий вепрь","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"],HandItems:[{id:"minecraft:iron_axe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:leather_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 56
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 6
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.3
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 56
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 5
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
