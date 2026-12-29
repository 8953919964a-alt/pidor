$damage @a[distance=..$(radius)] $(dmg) minecraft:magic
execute as @a[distance=..10] run effect give @s minecraft:darkness 4 0 true
particle minecraft:portal ~ ~1 ~ 2 1 2 0.4 60
playsound minecraft:entity.enderman.portal hostile @a ~ ~ ~ 1 0.8
