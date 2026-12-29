scoreboard players set #ph_hybrid e2_state 1
tellraw @a[distance=..30] [{"text":"Страж Карьера зовёт вепря!","color":"gold"}]
summon minecraft:piglin_brute ~ ~ ~ {Tags:["e2_tmp","e2_mob"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 56
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 6
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 2
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.3
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.0
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 56
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 5
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 3
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
