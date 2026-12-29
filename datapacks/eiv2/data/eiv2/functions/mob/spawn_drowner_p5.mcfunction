summon minecraft:drowned 991 69 48 {CustomName:'{"text":"Lv4 Утопленник-рыбак","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"],HandItems:[{id:"minecraft:trident",Count:1b},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 60
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.26
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 60
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
