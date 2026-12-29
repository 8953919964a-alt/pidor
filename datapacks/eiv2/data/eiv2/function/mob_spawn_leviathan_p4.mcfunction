summon minecraft:zombified_piglin 906 61 138 {CustomName:'{"text":"Lv7 ⭐ Левиафан-молодняк","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite"],HandItems:[{id:"minecraft:iron_axe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:chainmail_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 420
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 10
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 6
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.24
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.3
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 420
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 11
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 7
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
