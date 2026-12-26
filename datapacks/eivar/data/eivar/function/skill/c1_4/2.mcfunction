particle minecraft:crimson_spore ~ ~1 ~ 3 1 3 0 200
playsound minecraft:entity.wither.shoot player @s ~ ~ ~ 0.6 1.4
effect give @s instant_health 1 2
execute as @e[tag=mob,distance=..5] run tag @s add aoe
execute as @e[tag=mob,distance=..5] run damage @s 22 minecraft:player_attack by @p
