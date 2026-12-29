summon minecraft:spider 861 63 210 {CustomName:'{"text":"Lv2 Тростниковая тварь","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"]}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 14
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.34
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 14
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 3
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 2
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
