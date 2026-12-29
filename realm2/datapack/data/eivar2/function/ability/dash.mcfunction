execute at @s anchored eyes positioned ^ ^ ^ run tp @s ~ ~ ~
execute at @s run particle minecraft:cloud ~ ~ ~ 0.6 0.6 0.6 0.05 20
$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack
playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1 1
