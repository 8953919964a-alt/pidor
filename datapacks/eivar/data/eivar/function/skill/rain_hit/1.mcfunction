particle minecraft:crit ~ ~3 ~ 2.5 2 2.5 0.3 300 force
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 2 0.7
execute as @e[tag=mob,distance=..6] run tag @s add aoe
execute as @e[tag=mob,distance=..6] run damage @s 18 minecraft:player_attack by @p
