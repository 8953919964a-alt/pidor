particle minecraft:explosion ~ ~0.5 ~ 2.5 0.5 2.5 0 30 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 0.7
execute as @a[distance=..5] run damage @s 8.8 minecraft:magic
effect give @a[distance=..5] slowness 4 2
