playsound minecraft:entity.ghast.shoot player @s ~ ~ ~ 0.6 1.2
scoreboard players set #ray tmp 0
execute anchored eyes positioned ^ ^ ^0.8 run function eivar:skill/fire_ray
