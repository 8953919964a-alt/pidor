particle minecraft:snowflake ~ ~0.5 ~ 3 0.4 3 0.02 200
effect give @e[tag=mob,distance=..6] slowness 5 3
execute as @e[tag=mob,distance=..6] run tag @s add aoe
execute as @e[tag=mob,distance=..6] run damage @s 20 minecraft:indirect_magic by @p
