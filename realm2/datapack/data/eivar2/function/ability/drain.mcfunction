$execute as @a[distance=..$(radius)] run damage @s $(dmg) minecraft:magic
execute as @s run effect give @s minecraft:regeneration 3 1 true
particle minecraft:heart ~ ~2 ~ 1 0.6 1 0.1 10
playsound minecraft:entity.witch.drink hostile @a ~ ~ ~ 1 1
