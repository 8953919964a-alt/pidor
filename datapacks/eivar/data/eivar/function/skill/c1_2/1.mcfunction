particle minecraft:sweep_attack ~ ~1 ~ 2.5 0.3 2.5 0 40
playsound minecraft:entity.player.attack.sweep player @s ~ ~ ~ 1 0.6
execute as @e[tag=mob,distance=..5] run tag @s add aoe
execute as @e[tag=mob,distance=..5] run damage @s 10 minecraft:player_attack by @p
