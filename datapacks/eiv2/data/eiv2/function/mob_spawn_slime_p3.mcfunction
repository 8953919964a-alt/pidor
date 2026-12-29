summon minecraft:slime 902 69 304 {CustomName:'{"text":"Lv3 Озёрный слизень","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"],Size:1}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 22
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.22
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.6
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 22
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
