$damage @a[distance=..$(radius)] $(dmg) minecraft:freeze
execute as @a[distance=..8] run effect give @s minecraft:slowness 4 1 true
particle minecraft:snowflake ~ ~1 ~ 2 1 2 0.1 40
playsound minecraft:block.glass.break hostile @a ~ ~ ~ 1 0.6
