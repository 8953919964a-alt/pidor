$execute at @a[distance=..$(radius)] run summon minecraft:marker ~ ~10 ~ {Tags:["r2meteor"]}
$damage @a[distance=..$(radius)] $(dmg) minecraft:mob_attack
particle minecraft:lava ~ ~1 ~ 3 2 3 0.2 60
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 1 0.5
