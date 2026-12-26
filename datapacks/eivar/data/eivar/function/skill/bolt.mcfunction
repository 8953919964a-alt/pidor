scoreboard players set @s cdb 14
playsound minecraft:entity.blaze.shoot player @s ~ ~ ~ 0.5 1.8
scoreboard players set #ray tmp 0
execute anchored eyes positioned ^ ^ ^0.8 run function eivar:skill/bolt_ray
