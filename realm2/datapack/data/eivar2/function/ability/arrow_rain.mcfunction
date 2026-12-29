$execute as @a[distance=..$(radius)] run particle minecraft:crit ~ ~3 ~ 1 1 1 0.4 30
$damage @a[distance=..$(radius)] $(dmg) minecraft:arrow
playsound minecraft:entity.arrow.shoot hostile @a ~ ~ ~ 1 1.2
