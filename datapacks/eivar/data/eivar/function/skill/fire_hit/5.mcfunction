particle minecraft:explosion ~ ~ ~ 1 1 1 0 8 force
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.8 1.4
execute as @e[tag=mob,distance=..3.5] run tag @s add aoe
execute as @e[tag=mob,distance=..3.5] run damage @s 42 minecraft:indirect_magic by @p
