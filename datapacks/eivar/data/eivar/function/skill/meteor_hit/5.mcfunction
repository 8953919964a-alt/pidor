particle minecraft:explosion_emitter ~ ~ ~ 2 1 2 0 4 force
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 2 0.6
execute as @e[tag=mob,distance=..7] run tag @s add aoe
execute as @e[tag=mob,distance=..7] run damage @s 108 minecraft:indirect_magic by @p
