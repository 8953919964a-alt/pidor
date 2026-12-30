execute as @a[distance=..3.5] run damage @s 14 eiv2:magic by @e[tag=e2_boss_raid,limit=1]
particle minecraft:explosion ~ ~1 ~ 1 0.6 1 0.1 20
playsound minecraft:entity.generic.explode master @a[distance=..40] ~ ~ ~ 0.8 1
