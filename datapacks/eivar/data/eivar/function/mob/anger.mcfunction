execute store result score #h tmp run data get entity @s Health 1000
damage @s 0.01 minecraft:player_attack by @p
execute store result entity @s Health float 0.001 run scoreboard players get #h tmp
