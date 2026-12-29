summon minecraft:stray 904 55 37 {CustomName:'{"text":"Lv5 ⭐ Тень под пирсом","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite"],HandItems:[{id:"minecraft:stone_sword",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:chainmail_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 135
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 7
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.36
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.05
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 135
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 9
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 5
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
