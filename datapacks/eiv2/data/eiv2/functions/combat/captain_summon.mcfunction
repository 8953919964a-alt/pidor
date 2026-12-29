scoreboard players set @s e2_tmp 1
tellraw @a[distance=..20] [{"text":"Капитан зовёт утопленников!","color":"red"}]
summon minecraft:drowned ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 60
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.26
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 60
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:drowned ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 60
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.26
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 60
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 6
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 4
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
