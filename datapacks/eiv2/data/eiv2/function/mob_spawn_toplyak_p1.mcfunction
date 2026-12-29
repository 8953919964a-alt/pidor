summon minecraft:husk 1100 61 198 {CustomName:'{"text":"Lv2 Топляк-грузчик","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"]}
attribute @e[tag=e2_tmp,limit=1] minecraft:max_health base set 18
attribute @e[tag=e2_tmp,limit=1] minecraft:attack_damage base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:armor base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:movement_speed base set 0.2
attribute @e[tag=e2_tmp,limit=1] minecraft:scale base set 1.15
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 18
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 2
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 2
execute as @e[tag=e2_tmp,limit=1] run function eiv2:combat_nameplate_prep
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
