scoreboard players set #ph_phys e2_state 1
tellraw @a[distance=..30] [{"text":"Громила втаптывает слизней в бой!","color":"red"}]
summon minecraft:slime ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 64
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.22
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.6
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 64
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:slime ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 64
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 3
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 0
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.22
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.6
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 64
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 4
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
