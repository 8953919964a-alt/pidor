execute as @a[distance=..14] run effect give @s minecraft:mining_fatigue 8 1 true
$damage @a[distance=..$(radius)] $(dmg) minecraft:magic
particle minecraft:soul ~ ~1 ~ 2 1 2 0.1 40
playsound minecraft:entity.wither.ambient hostile @a ~ ~ ~ 1 0.7
