summon minecraft:pillager 910 51 -28 {CustomName:'{"text":"Lv4 ⭐ Портовый надзиратель","color":"red","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_elite"],HandItems:[{id:"minecraft:crossbow",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:iron_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 150
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 4
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.26
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.05
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 150
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 7
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
