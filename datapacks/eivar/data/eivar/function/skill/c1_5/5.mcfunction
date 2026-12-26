particle minecraft:explosion_emitter ~ ~1 ~ 3 0 3 0 8 force
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1 1
effect give @s strength 10 1
effect give @s resistance 6 2
execute as @e[tag=mob,distance=..8] run tag @s add aoe
execute as @e[tag=mob,distance=..8] run damage @s 102 minecraft:player_attack by @p
