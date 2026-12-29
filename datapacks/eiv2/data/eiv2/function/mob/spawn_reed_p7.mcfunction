summon minecraft:spider 861 63 210 {CustomName:'{"text":"Lv2 Тростниковая тварь","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 30
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 4
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.34
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 30
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 3
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 2
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
