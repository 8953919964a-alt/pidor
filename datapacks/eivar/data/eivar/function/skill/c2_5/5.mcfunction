particle minecraft:end_rod ~ ~6 ~ 6 1 6 0.3 500 force
particle minecraft:explosion ~ ~1 ~ 6 1 6 0 40 force
playsound minecraft:entity.firework_rocket.large_blast player @a ~ ~ ~ 2 0.8
execute as @e[tag=mob,distance=..12] run tag @s add aoe
execute as @e[tag=mob,distance=..12] run damage @s 114 minecraft:player_attack by @p
