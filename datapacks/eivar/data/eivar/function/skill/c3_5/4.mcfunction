particle minecraft:explosion_emitter ~ ~1 ~ 5 0 5 0 14 force
particle minecraft:dragon_breath ~ ~1 ~ 6 1 6 0.05 400 force
playsound minecraft:entity.ender_dragon.growl player @a ~ ~ ~ 1 1.2
execute as @e[tag=mob,distance=..12] run tag @s add aoe
execute as @e[tag=mob,distance=..12] run damage @s 112 minecraft:indirect_magic by @p
