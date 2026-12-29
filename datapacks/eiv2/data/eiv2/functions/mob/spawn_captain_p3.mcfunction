summon minecraft:zombie_villager 851 63 98 {CustomName:'{"text":"Lv6 ⭐ Капитан утопленников","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite"],HandItems:[{id:"minecraft:iron_sword",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:iron_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
