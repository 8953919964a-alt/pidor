scoreboard players set #ph2_baron e2_state 1
tellraw @a[distance=..30] [{"text":"Хозяйка зовёт Теней под пирсом!","color":"dark_purple"}]
summon minecraft:stray ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 135
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 7
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.36
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.05
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 135
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 9
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 5
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:stray ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 135
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 7
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.36
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.05
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 135
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 9
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 5
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
